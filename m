From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: add web assembly engines
Date: Mon, 14 Sep 2026 06:28:25 +0000
Message-ID: <562695.rc4002693561@nixpkgs.nixlore.dev>
In-Reply-To: <562695@nixpkgs.nixlore.dev>
References: <562695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562695#discussion_r4002693561
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wamr/package.nix b/pkgs/by-name/wa/wamr/package.nix
> @@ -20,6 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    cmakeFlags = [
>      "-DWAMR_BUILD_SIMD=0"
> +    "-DBUILD_SHARED_LIBS=ON"

This changes wamr globally, not just for crun. Currently `wamrc` is the only other consumer (it builds from wamr's source rather than depending on this package, so it wouldn't break), but this still changes wamr's default output from static to shared for any future consumer. Consider either scoping this to crun with `wamr.overrideAttrs (old: { cmakeFlags = old.cmakeFlags ++ [ "-DBUILD_SHARED_LIBS=ON" ]; })` in the crun derivation, or splitting it into its own PR/commit so the change to wamr's output is reviewed independently.
