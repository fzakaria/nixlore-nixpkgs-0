From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayvr: init at 26.1.2
Date: Sun, 11 Jan 2026 20:34:00 +0000
Message-ID: <478553.rc2680230035@nixpkgs.nixlore.dev>
In-Reply-To: <478553.patch.0465aeb80666@nixpkgs.nixlore.dev>
References: <478553@nixpkgs.nixlore.dev> <478553.patch.0465aeb80666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478553#discussion_r2680230035
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  pkg-config,
> +  procps,
> +  pulseaudio,
> +  rustPlatform,
> +  shaderc,
> +  testers,
> +  wayvr,
> +  withOpenVR ? true,

This still doesn't seem to build on aarch64, which is why it was disabled in wlx-overlay-s:

```
       >    Compiling wayland-protocols v0.32.10
       >    Compiling wayland-cursor v0.31.12
       >    Compiling calloop-wayland-source v0.3.0
       >    Compiling calloop-wayland-source v0.4.1
       >    Compiling url v2.5.7
       >    Compiling system-deps v6.2.2
       >    Compiling wayvr-ipc v0.1.0 (/build/source/wayvr-ipc)
       >    Compiling h2 v0.4.12
       >    Compiling libspa-sys v0.8.0 (https://gitlab.freedesktop.org/galister/pipewire-rs.git?rev=ba32202c3c391004c3bb533b58fa75a50e47ff57#ba32202c)
       >    Compiling pipewire-sys v0.8.0 (https://gitlab.freedesktop.org/galister/pipewire-rs.git?rev=ba32202c3c391004c3bb533b58fa75a50e47ff57#ba32202c)
       >    Compiling libspa v0.8.0 (https://gitlab.freedesktop.org/galister/pipewire-rs.git?rev=ba32202c3c391004c3bb533b58fa75a50e47ff57#ba32202c)
       >    Compiling async-native-tls v0.5.0
       >    Compiling zbus_names v4.2.0
       >    Compiling autocxx-build v0.27.1
       >    Compiling zbus_macros v5.12.0
       >    Compiling ovr_overlay_sys v0.0.0 (https://github.com/galister/ovr_overlay_oyasumi?rev=8d62c73d5f17e4210d6d0cd52e7f3953eb9b481a#8d62c73d)
       > error[E0425]: cannot find value `input_files` in this scope
       >   --> /build/wayvr-26.1.2-vendor/ovr_overlay_sys-0.0.0/build.rs:68:18
       >    |
       > 68 |         for f in input_files {
       >    |                  ^^^^^^^^^^^ not found in this scope
       >
       > For more information about this error, try `rustc --explain E0425`.
```

Can you restore the conditional there?
