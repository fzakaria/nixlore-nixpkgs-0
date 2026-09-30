From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Wed, 30 Sep 2026 23:14:36 +0000
Message-ID: <566996.rc4150207064@nixpkgs.nixlore.dev>
In-Reply-To: <566996.patch.6f1d70d86612@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.patch.6f1d70d86612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4150207064
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
> @@ -1,73 +1,395 @@
> [...]
> +    libxrandr
> +    ocl-icd
> +    openssl
> +    pcsclite
> +    sane-backends
> +    vte # provides Vte-2.91.typelib, needed by the install wizard
> +    zlib
> +  ];

Comparing runtimeLibs/runtimeLibs32 against upstream Wine's dependency list, several libraries Wine resolves at runtime are missing here.

| Missing | wine ref | Why it matters for the bundled Wine |
|---|---|---|
| fontconfig | https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L188 | libfontconfig.so.1 is dlopened for font enumeration. freetype alone gives no font lookup, so Windows apps would render no text. This is the one I'd call a blocker. |
| cairo | https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L178 | libcairo.so.2 is in the closure via gtk3, but ${lib.getLib gtk3}/lib does not contain it, so the RUNPATH entry added for gtk3 does not help. GDI+ text rendering needs it. |
| libdrm | https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L224 | Pulled in by the GL/X11 path; present in the closure via libGL, but same problem: the directory is not on the RUNPATH. |
| cups | https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L176 | Printing. lcms2 is present, which only covers colour management, not the print path. |
| libudev (udev) | https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L192 | Hotplug/device enumeration. |
| libcap | https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L174 | Linux-only capability queries. |
| dbus | https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L177 | Wine's dbus-backed services. |
| gnutls | https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L219 | Schannel. Only openssl is present here. |
| unixodbc | https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L179 | ODBC, which is a listed CrossOver feature. |
| vulkan-loader | https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L193-L195 | DXVK, which CrossOver 24+ ships by default, is unusable without a loader. |
| SDL2 | https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L196 | Joysticks and the SDL-based input path. |
| libxcomposite, libxfixes, libxrender, libxxf86vm, libxinerama | https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L230, https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L232, https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L236, https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L237, https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L191 | Window management; fullscreen and window decoration break without them. The current list has libx11, libxcursor, libxext, libxi, libxrandr only. |
| libva, libv4l, ncurses | https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L182, https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L184, https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emernels/wine/base.nix#L181 | Video accel, V4L capture, and the console/vt100 driver respectively. |
| samba4, libkrb5 | https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L180, https://github.com/NixOS/nixpkgs/blob/c9373352f94dda65f17aa8a24892fe70adc85dc6/pkgs/applications/emulators/wine/base.nix#L187 | Only if netapiSupport matters for CrossOver; probably droppable. |


There is a drift hazard: nothing enforces that `runtimeLibs` and `runtimeLibs32` stay in sync, and a one-sided addition silently breaks either 64-bit or win32 bottles. Worth deriving the second list from the first, so better to keep one attribute name list (`runtimeLibNames = [ "alsa-lib" ... ]`) and do `map (n: lib.getAttr n pkgs) runtimeLibNames` / `map (n: lib.getAttr n pkgsi686Linux) runtimeLibNames`. That makes them parity structural and removes the duplicated 28-line list.

Not a blocker for merge though.
