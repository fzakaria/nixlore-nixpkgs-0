From: "ehmvi" <ehmvi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: crashes when opening a project on aarch64-darwin
Date: Tue, 13 Oct 2026 15:12:01 +0000
Message-ID: <485083.c6148747146@nixpkgs.nixlore.dev>
In-Reply-To: <485083@nixpkgs.nixlore.dev>
References: <485083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485083#issuecomment-6148747146
X-GitHub-Login: ehmvi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happening on nixos-unstable 7fd4004d0511991fff3a0524856a9be09e28c5f0 (aarch64-darwin, M1 Pro, macOS 26.6.2), with both `godot_4_5` and `godot_4_6` (4.6.3). This reproduces it without a project, since it forces the Metal driver at startup:

    nix run github:NixOS/nixpkgs/7fd4004d0511991fff3a0524856a9be09e28c5f0#godot_4_5 -- --rendering-driver metal --rendering-method mobile

It dies with SIGBUS. The crashing frames are spirv-cross code inside libMoltenVK.dylib, not in the godot binary, called from `RenderingShaderContainerMetal::_set_code_from_spirv`.

That makes me think of a symbol clash, though I can't rule out the `-fmodules` hack: our moltenvk is built with the `spirv_cross` namespace instead of upstream's `MVK_spirv_cross` ([package.nix#L77-L79](https://github.com/NixOS/nixpkgs/blob/7fd4004d0511991fff3a0524856a9be09e28c5f0/pkgs/by-name/mo/moltenvk/package.nix#L77-L79)), and Godot's Metal driver compiles its own vendored spirv-cross in the same namespace ([drivers/metal/SCsub](https://github.com/godotengine/godot/blob/4.5.1-stable/drivers/metal/SCsub#L12-L20)). So Godot may end up calling MoltenVK's copy, which is a different version. I haven't tested a fix. cc @reckenrode

`--rendering-driver vulkan` works around it for both versions and keeps Forward+/Mobile.

Crash report excerpt (godot_4_5)
Exception Type:    EXC_BAD_ACCESS (SIGBUS)

    Thread 8 Crashed:: WorkerThread 3
    0   libMoltenVK.dylib         spirv_cross::CompilerGLSL::reset(unsigned int) + 148
    1   libMoltenVK.dylib         spirv_cross::CompilerMSL::compile() + 1636
    2   godot.macos.editor.arm64  RenderingShaderContainerMetal::_set_code_from_spirv(Vector<RenderingDeviceCommons::ShaderStageSPIRVData> const&) + 2060

Disclosure: I used Claude (Opus 5.5) to help read the crash reports, look through the nixpkgs and Godot sources. I reproduced the crash myself and checked the links.
