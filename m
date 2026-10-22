From: "dfdgsdfg" <dfdgsdfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kime: 3.1.1 -> 3.2.0
Date: Thu, 22 Oct 2026 12:55:49 +0000
Message-ID: <566861.rc4348563927@nixpkgs.nixlore.dev>
In-Reply-To: <566861.rc4307181875@nixpkgs.nixlore.dev>
References: <566861@nixpkgs.nixlore.dev> <566861.rc4307181875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566861#discussion_r4348563927
X-GitHub-Login: dfdgsdfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kime/package.nix b/pkgs/by-name/ki/kime/package.nix
> @@ -49,15 +50,19 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-FP7uHsLVozB6kpwCuNFrYY2j6RQUL6n41hfvlFN5/qI=";
>    };
>  
> +  patches = [
> +    # Qt5 input context discovery fix from upstream #785, merged after the 3.2.0 release.
> +    (fetchpatch {
> +      url = "https://github.com/Riey/kime/commit/bf443176f2eb49899daf819618c0be322cba3d55.patch";

Updated in a83d8ea2dfc021327a0fae05aa85c68592d2f389 to fetch the merged upstream commit [8369b5faf78a49f3c1d0d0da0f43b5777fbda17d](https://github.com/Riey/kime/commit/8369b5faf78a49f3c1d0d0da0f43b5777fbda17d). `docs/CHANGELOG.md` is excluded, leaving the normalized code patch byte-for-byte identical to the previous patch with the same SHA-256. Verified clean application to v3.2.0 with zero fuzz.
