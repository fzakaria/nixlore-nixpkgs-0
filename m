From: "jrobsonchase" <jrobsonchase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit-libwebrtc: 125-unstable-2025-07-25 -> 137-unstable-2026-03-12, enable x11 and pipewire, zed-editor: 0.226.5 -> 0.228.0
Date: Sun, 11 Jan 2026 20:16:19 +0000
Message-ID: <478907.rc2680203863@nixpkgs.nixlore.dev>
In-Reply-To: <478907.patch.6a6b02f3c1bf@nixpkgs.nixlore.dev>
References: <478907@nixpkgs.nixlore.dev> <478907.patch.6a6b02f3c1bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478907#discussion_r2680203863
X-GitHub-Login: jrobsonchase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-libwebrtc/package.nix b/pkgs/by-name/li/livekit-libwebrtc/package.nix
> @@ -174,6 +198,18 @@ stdenv.mkDerivation {
> [...]
> +    libxdamage
> +    libxfixes
> +    libxrandr
> +    libxtst
> +    libxext
> +    libxcomposite
> +    xorg.libX11
> +    xorg.libXi

Buncha new dependencies needed for the `rtc_use_pipewire=true` and `rtc_use_x11=true` change.

Are those options *always* something that we want? Or should they be configurable, producing multiple flavors of libwebrtc?
