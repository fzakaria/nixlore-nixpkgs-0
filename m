From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad: apply boost 1.89 patch
Date: Wed, 25 Feb 2026 13:03:47 +0000
Message-ID: <493813.rc2852936251@nixpkgs.nixlore.dev>
In-Reply-To: <493813.patch.27e907633015@nixpkgs.nixlore.dev>
References: <493813@nixpkgs.nixlore.dev> <493813.patch.27e907633015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493813#discussion_r2852936251
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad/package.nix b/pkgs/by-name/op/openscad/package.nix
> @@ -201,7 +208,7 @@ stdenv.mkDerivation rec {
>  
>    passthru.tests = {
>      lib3mf_support =
> -      runCommand "${pname}-lib3mf-support-test"
> +      runCommand "${finalAttrs.pname}-lib3mf-support-test"
>          {
>            nativeBuildInputs = [ openscad ];

Given the other `finalAttrs` tidying, can this become `nativeBuildInputs = [ finalAttrs.finalPackage ]`?
