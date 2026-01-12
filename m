From: "jrobsonchase" <jrobsonchase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit-libwebrtc: 125-unstable-2025-07-25 -> 137-unstable-2026-03-12, enable x11 and pipewire, zed-editor: 0.226.5 -> 0.228.0
Date: Mon, 12 Jan 2026 14:54:18 +0000
Message-ID: <478907.rc2682625053@nixpkgs.nixlore.dev>
In-Reply-To: <478907.rc2680205829@nixpkgs.nixlore.dev>
References: <478907@nixpkgs.nixlore.dev> <478907.rc2680205829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478907#discussion_r2682625053
X-GitHub-Login: jrobsonchase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-libwebrtc/package.nix b/pkgs/by-name/li/livekit-libwebrtc/package.nix
> @@ -131,13 +148,20 @@ stdenv.mkDerivation {
>            -delete
>        fi
>      done
> +
> +    # Trick the update_rust.py script into thinking we have *this specfiic* rust available.
> +    # It isn't actually needed for the libwebrtc build, but GN will fail if it isn't there.
> +    mkdir -p third_party/rust-toolchain
> +    echo "rustc 1.90 1234 (c8f94230282a8e8c1148f3e657f0199aad909228-1-llvmorg-21-init-9266-g09006611 chromium)" > third_party/rust-toolchain/VERSION

Done
