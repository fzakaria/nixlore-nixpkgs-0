From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: crashes when opening a project on aarch64-darwin
Date: Tue, 20 Oct 2026 20:16:26 +0000
Message-ID: <485083.c6300535917@nixpkgs.nixlore.dev>
In-Reply-To: <485083@nixpkgs.nixlore.dev>
References: <485083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485083#issuecomment-6300535917
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this with a Godot .NET game on an Apple M4 (macOS 27.0.1), with `godot-mono` 4.6.3 from nixos-26.05 (`26f4107e47e3ad0ffd0db220469ba83b6f6d96e8`). `--rendering-driver metal` aborts 3 of 3 times with `pointer being freed was not allocated` in `spirv_cross::ShaderResources::~ShaderResources()`, under `RenderingShaderContainerMetal::_set_code_from_spirv`. Vulkan and OpenGL start. The official 4.6.3 build runs Metal without a problem. This supports the symbol-clash theory above, and the approach of #574016.

**The Metal driver calls into MoltenVK's SPIRV-Cross.** The nixpkgs Godot links `libMoltenVK.dylib` dynamically. Because MoltenVK is built with `SPIRV_CROSS_NAMESPACE_OVERRIDE=spirv_cross`, the dylib exports SPIRV-Cross in the same namespace as Godot's vendored copy. In the Godot binary, 14 `spirv_cross` functions are bound to `libMoltenVK` (`Parser::Parser`, `Parser::parse`, `CompilerMSL::CompilerMSL`, `CompilerMSL::compile`, `Compiler::get_shader_resources` and others). The inline destructors (`ShaderResources::~ShaderResources`, `CompilerMSL::~CompilerMSL`, `Parser::~Parser`) are compiled into Godot from its own headers:
```sh
rev=26f4107e47e3ad0ffd0db220469ba83b6f6d96e8
out=$(nix build --no-link --print-out-paths "github:NixOS/nixpkgs/$rev#godot-mono^out")
bin=$(dirname "$(readlink -f "$out/libexec/.godot.macos.editor.arm64.mono-wrapped")")/.godot.macos.editor.arm64.mono-wrapped
otool -L "$bin" | grep MoltenVK                                         # /nix/store/...-MoltenVK-1.4.1/lib/libMoltenVK.dylib
/usr/bin/nm -m "$bin" | grep 11spirv_cross | grep -c 'from libMoltenVK' # 14
/usr/bin/nm -m "$bin" | c++filt | grep 'ShaderResources::~'             # non-external, in the godot binary
```
**The two copies have different layouts.** Godot 4.6.3 vendors SPIRV-Cross at `d7440cbc` ([`thirdparty/README.md`](https://github.com/godotengine/godot/blob/4.6.3-stable/thirdparty/README.md)). Its `ShaderResources` has 16 `SmallVector` members. The nixpkgs `spirv-cross` 1.4.341.0 that MoltenVK 1.4.1 uses adds a 17th, `SmallVector<Resource> tensors`, between `gl_plain_uniforms` and `push_constant_buffers` ([`spirv_cross.hpp` at vulkan-sdk-1.4.341.0](https://github.com/KhronosGroup/SPIRV-Cross/blob/vulkan-sdk-1.4.341.0/spirv_cross.hpp#L106)). `get_shader_resources()` in MoltenVK builds the 17-member struct, and Godot's inline destructor frees it as the 16-member one. That matches the abort in `~ShaderResources`.

**A rebuild with a namespaced SPIRV-Cross runs Metal.** I rebuilt `godot-mono` at the same revision. The only change was MoltenVK built against `spirv-cross` with `SPIRV_CROSS_NAMESPACE_OVERRIDE=MVK_spirv_cross`, without the `spirv_cross` substitution in its `postPatch`. The `-fmodules -fcxx-modules` removal in the Godot derivation stayed as it is, so that removal is not the cause.

The expression
```nix
# nix build --impure -f rebuild.nix
let
  pkgs = import (builtins.getFlake "github:NixOS/nixpkgs/26f4107e47e3ad0ffd0db220469ba83b6f6d96e8") {
    system = "aarch64-darwin";
    overlays = [
      (final: prev: {
        moltenvk =
          (prev.moltenvk.override {
            spirv-cross = prev.spirv-cross.overrideAttrs (o: {
              cmakeFlags = (o.cmakeFlags or [ ]) ++ [ "-DSPIRV_CROSS_NAMESPACE_OVERRIDE=MVK_spirv_cross" ];
            });
          }).overrideAttrs
            (o: {
              postPatch =
                builtins.replaceStrings
                  [ "--replace-fail SPIRV_CROSS_NAMESPACE_OVERRIDE=MVK_spirv_cross SPIRV_CROSS_NAMESPACE_OVERRIDE=spirv_cross" ]
                  [ "--replace-quiet SPIRV_CROSS_NAMESPACE_OVERRIDE=MVK_spirv_cross SPIRV_CROSS_NAMESPACE_OVERRIDE=MVK_spirv_cross" ]
                  o.postPatch;
            });
      })
    ];
  };
in
pkgs.godot-mono
```
The build took about 37 minutes on the M4, for Godot, MoltenVK, SPIRV-Cross and four dependents. Here are the results:

- The binary binds no `spirv_cross` symbol to `libMoltenVK` (`/usr/bin/nm -m … | grep 11spirv_cross | grep -c 'from libMoltenVK'` gives 0).
- `--rendering-driver metal` starts a Forward+ project 3 of 3 times (`Metal 4.0 - Forward+ - Using Device #0: Apple - Apple M4 (Apple9)`).
- `vulkan` and `opengl3` still start.

The overlay keeps MoltenVK 1.4.1, but the namespace change is the same as in #574016.

One more data point: with the current package, an export with the shader baker turned on also aborts (exit 134). It goes through the same `_set_code_from_spirv` path.
