From: "jrobsonchase" <jrobsonchase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit-libwebrtc: 125-unstable-2025-07-25 -> 137-unstable-2026-03-12, enable x11 and pipewire, zed-editor: 0.226.5 -> 0.228.0
Date: Sun, 11 Jan 2026 20:13:58 +0000
Message-ID: <478907.rc2680200486@nixpkgs.nixlore.dev>
In-Reply-To: <478907.patch.6a6b02f3c1bf@nixpkgs.nixlore.dev>
References: <478907@nixpkgs.nixlore.dev> <478907.patch.6a6b02f3c1bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478907#discussion_r2680200486
X-GitHub-Login: jrobsonchase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-libwebrtc/package.nix b/pkgs/by-name/li/livekit-libwebrtc/package.nix
> @@ -251,14 +291,15 @@ stdenv.mkDerivation {
> [...]
>  
>      pushd ../..
>      find . -name "*.h" -print | cpio -pd $dev/include
>      popd
>    ''
>    + lib.optionalString stdenv.hostPlatform.isLinux ''
> -    install -m0644 libwebrtc.so libthird_party_boringssl.so $out/lib
> +    install -m0644 libwebrtc.so $out/lib

`libthird_party_boringssl.so` seems to have disappeared (or was moved). Probably need to either find it if it's still needed, or remove the corresponding install lines from the darwin output.
