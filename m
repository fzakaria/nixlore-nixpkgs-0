From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: use cacert bundle instead of vendored CA file
Date: Sun, 25 Oct 2026 08:17:31 +0000
Message-ID: <578587.rc4370145858@nixpkgs.nixlore.dev>
In-Reply-To: <578587.patch.779efc9eaad5@nixpkgs.nixlore.dev>
References: <578587@nixpkgs.nixlore.dev> <578587.patch.779efc9eaad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578587#discussion_r4370145858
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
> @@ -228,6 +229,13 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  # remove this when https://github.com/renpy/renpy/issues/7466 is resolved

I think we shouldn't remove this even if they fixed that issue. The idea here is that for a next compromise we bump only our nixpkgs ca certs package, and everything in tree gets the updated root certs.
