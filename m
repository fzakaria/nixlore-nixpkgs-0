From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit-libwebrtc: link with lld on darwin, fix compiler warnings
Date: Thu, 09 Jul 2026 09:58:43 +0000
Message-ID: <539857.rc3550648175@nixpkgs.nixlore.dev>
In-Reply-To: <539857.rc3550621102@nixpkgs.nixlore.dev>
References: <539857@nixpkgs.nixlore.dev> <539857.rc3550621102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539857#discussion_r3550648175
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-libwebrtc/package.nix b/pkgs/by-name/li/livekit-libwebrtc/package.nix
> @@ -139,6 +141,10 @@ stdenv.mkDerivation {
>        --replace-fail "rtc_static_library" "rtc_shared_library" \
>        --replace-fail "complete_static_lib = true" ""
>  
> +    # Remove the libcxx hardening config to avoid clashes with nixpkgs' own compiler wrapper,
> +    # which already defines the hardening macros.
> +    sed -i '/config("libcxx_hardening") {/,/^}/c\config("libcxx_hardening") {}' build/config/compiler/build.gn

it's `BUILD.gn` but macOS APFS is case-insensitive so it passed on aarch64-darwin anyway :')
