From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.23.4 -> 0.25.0
Date: Thu, 24 Sep 2026 08:39:01 +0000
Message-ID: <566371.rc4091576971@nixpkgs.nixlore.dev>
In-Reply-To: <566371.patch.fabeabec80de@nixpkgs.nixlore.dev>
References: <566371@nixpkgs.nixlore.dev> <566371.patch.fabeabec80de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566371#discussion_r4091576971
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix
> @@ -63,23 +66,32 @@ let
>        };
>      } hookScript;
>  in
> -buildNpmPackage (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: {

Switching from `buildNpmPackage` to `stdenv.mkDerivation` drops the `strictDeps = true` setting that `buildNpmPackage` provided.
