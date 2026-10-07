From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Wed, 07 Oct 2026 00:04:33 +0000
Message-ID: <563730.c6027818824@nixpkgs.nixlore.dev>
In-Reply-To: <563730@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#issuecomment-6027818824
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I've noticed that while building these two packages, if `wayland-scanner` is not in the `buildInputs` (as opposed to `nativeBuildInputs`, per your suggestion), the build fails, like so:

```
river-channel> structuredAttrs is enabled
river-channel> Running phase: unpackPhase
river-channel> unpacking source archive /nix/store/hkb4adzjc5f1fv6vmq610r3dxwmhcjci-source
river-channel> source root is source
river-channel> Running phase: patchPhase
river-channel> Running phase: updateAutotoolsGnuConfigScriptsPhase
river-channel> Running phase: configurePhase
river-channel> Running phase: buildPhase
river-channel> zig build flags: -j16 -Dcpu=baseline --release=safe
river-channel> pkg-config --variable=pkgdatadir wayland-scanner
river-channel> Package wayland-scanner was not found in the pkg-config search path.
river-channel> Perhaps you should add the directory containing `wayland-scanner.pc'
river-channel> to the PKG_CONFIG_PATH environment variable
river-channel> No package 'wayland-scanner' found
river-channel> error: the following command failed with ExitCodeFailure:
river-channel> pkg-config --variable=pkgdatadir wayland-scanner
river-channel> error: the following build command failed with exit code 1:
river-channel> .zig-cache/o/c65bf9e8037415fa0cbb0d89e0914565/build /nix/store/83qs3ksyjclr149vpxbaz1z18wvi9rms-zig-0.16.0/bin/zig /nix/store/83qs3ksyjclr149vpxbaz1z18wvi9rms-zig-0.16.0/lib/zig /build/source .zig-cache /build/tmp.9yxh8QsiPc --seed 0x1abc99a2 -Z9bac05e80c02487b -j16 -Dcpu=baseline --release=safe --verbose
error: builder for '/nix/store/fjqq5irphsasxj0z2h3205p34c0cfdmy-river-channel-0.4.1.drv' failed with exit code 1;
       last 18 log lines:
       > structuredAttrs is enabled
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/hkb4adzjc5f1fv6vmq610r3dxwmhcjci-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > zig build flags: -j16 -Dcpu=baseline --release=safe
       > pkg-config --variable=pkgdatadir wayland-scanner
       > Package wayland-scanner was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `wayland-scanner.pc'
       > to the PKG_CONFIG_PATH environment variable
       > No package 'wayland-scanner' found
       > error: the following command failed with ExitCodeFailure:
       > pkg-config --variable=pkgdatadir wayland-scanner
       > error: the following build command failed with exit code 1:
       > .zig-cache/o/c65bf9e8037415fa0cbb0d89e0914565/build /nix/store/83qs3ksyjclr149vpxbaz1z18wvi9rms-zig-0.16.0/bin/zig /nix/store/83qs3ksyjclr149vpxbaz1z18wvi9rms-zig-0.16.0/lib/zig /build/source .zig-cache /build/tmp.9yxh8QsiPc --seed 0x1abc99a2 -Z9bac05e80c02487b -j16 -Dcpu=baseline --release=safe --verbose
       For full logs, run:
         nix log /nix/store/fjqq5irphsasxj0z2h3205p34c0cfdmy-river-channel-0.4.1.drv
```

So, I've added `wayland-scanner` back to `buildInputs` and both packages build properly now.
