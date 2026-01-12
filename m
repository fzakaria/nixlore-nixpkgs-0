From: "jrobsonchase" <jrobsonchase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit-libwebrtc: 125-unstable-2025-07-25 -> 137-unstable-2026-03-12, enable x11 and pipewire, zed-editor: 0.226.5 -> 0.228.0
Date: Mon, 12 Jan 2026 15:43:37 +0000
Message-ID: <478907.rc2682836758@nixpkgs.nixlore.dev>
In-Reply-To: <478907.rc2682767970@nixpkgs.nixlore.dev>
References: <478907@nixpkgs.nixlore.dev> <478907.rc2682767970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478907#discussion_r2682836758
X-GitHub-Login: jrobsonchase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-libwebrtc/package.nix b/pkgs/by-name/li/livekit-libwebrtc/package.nix
> @@ -131,13 +147,23 @@ stdenv.mkDerivation {
> [...]
>    + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    mkdir -p buildtools/linux64
>      ln -sf ${lib.getExe gn} buildtools/linux64/gn
>      substituteInPlace build/toolchain/linux/BUILD.gn \
>        --replace 'toolprefix = "aarch64-linux-gnu-"' 'toolprefix = ""'
>    ''
>    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p buildtools/linux64

Oops, that should be `mac`, not `linux64`. But otherwise, yes - these directories are no longer extant by default.

Fixed.
