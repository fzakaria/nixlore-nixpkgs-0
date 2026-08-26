From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: update ecosystem to 0.11.0
Date: Wed, 26 Aug 2026 21:17:07 +0000
Message-ID: <492535.rc3866798261@nixpkgs.nixlore.dev>
In-Reply-To: <492535.patch.c4412d5c82d1@nixpkgs.nixlore.dev>
References: <492535@nixpkgs.nixlore.dev> <492535.patch.c4412d5c82d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492535#discussion_r3866798261
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
> @@ -45,13 +47,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      --replace "<drm_fourcc.h>" "<libdrm/drm_fourcc.h>"
> -  '';
> +  patches = [
> +    (fetchpatch {
> +      name = "wayfire_fix_hermiticity";
> +      url = "https://github.com/WayfireWM/wayfire/commit/6cf51df330564d97d922cdaa84e0e130311d8337.patch";
> +      hash = "sha256-Drs5wuyF4cfzm3Jdv0fv05FeWjqNhHfVzJK7ZLM04v0=";
> +    })

I commented on the PR for this since updating the includes is not the correct fix
