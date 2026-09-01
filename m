From: "Titus-von-Koeller" <Titus-von-Koeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?deno:_WebGPU_silently_broken_=E2=80=94_wgpu_dlopens_libvulkan.s?= =?utf-8?q?o.1,_not_reachable_from_the_binary_(and_checkPhase_skips_the_we?= =?utf-8?q?bgpu_tests)?=
Date: Tue, 01 Sep 2026 12:22:09 +0000
Message-ID: <558776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558776
X-GitHub-Login: Titus-von-Koeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`deno` embeds wgpu for WebGPU and `dlopen`s `libvulkan.so.1` at runtime. The
package neither links vulkan-loader nor puts it on the binary's runpath, so on
NixOS every adapter request silently returns null — WebGPU appears supported
(`navigator.gpu` exists) but no adapter is ever found:

    $ deno eval "console.log(await navigator.gpu?.requestAdapter())"
    null

With vulkan-loader reachable from the binary, the same call returns a hardware
adapter and `requestDevice()` succeeds (verified on an RTX 4090, NVIDIA 595.71.05
open kernel modules, NixOS 26.05):

    $ LD_LIBRARY_PATH=$(nix build --no-link --print-out-paths nixpkgs#vulkan-loader)/lib \
        deno eval "const a = await navigator.gpu.requestAdapter(); \
                   console.log(a ? 'adapter OK' : 'no adapter'); \
                   console.log((await a.requestDevice()) ? 'device OK' : 'device failed')"
    adapter OK
    device OK

This is invisible to CI because `checkPhase` skips the WebGPU suite
(`--skip=js_unit_tests::webgpu_test` in `pkgs/by-name/de/deno/package.nix`).

### Steps to reproduce

1. On any NixOS system with working Vulkan (e.g. `vkcube` renders):
2. `nix run nixpkgs#deno -- eval "console.log(await navigator.gpu?.requestAdapter())"`
3. Prints `null`.

### Expected behavior

A hardware adapter, as returned by wgpu in other packaged embedders
(e.g. firefox, whose wrapper carries vulkan-loader).

### Proposed fix

Same situation and same fix as zed-editor (#337761), which also embeds wgpu —
put the loader on the binary's own runpath (lowest precedence, can't shadow
anything; the nixpkgs vulkan-loader finds ICDs via its built-in
`/run/opengl-driver/share` sysconfdir, so nothing else is needed):

    postFixup = ''
      patchelf --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]} $out/bin/deno
    '';

Happy to open a PR. Independently, the `webgpu_test` skip deserves a comment
(or un-skipping where the sandbox allows) so the gap stays visible.

Workaround for users meanwhile:

    (pkgs.runCommand "deno-with-vulkan" { nativeBuildInputs = [ pkgs.patchelf ]; } ''
      mkdir -p $out/bin
      cp ${pkgs.deno}/bin/deno $out/bin/deno
      chmod +w $out/bin/deno
      patchelf --add-rpath ${pkgs.lib.makeLibraryPath [ pkgs.vulkan-loader ]} $out/bin/deno
      chmod -w $out/bin/deno
    '')

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.48, NixOS, 26.05 (Yarara), 26.05.20260829.c5c4a43`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - deno: 2.9.5 (current master and 26.05)

### Notify maintainers

@jk @ofalvai @mynacol

---
GitHub: https://github.com/NixOS/nixpkgs/issues/558776
