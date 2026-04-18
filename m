From: "snoweuph" <snoweuph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] some-sass-language-server: init at 2.3.5
Date: Sat, 18 Apr 2026 11:44:41 +0000
Message-ID: <459753.rc3105092473@nixpkgs.nixlore.dev>
In-Reply-To: <459753.patch.e32ee5ac16e2@nixpkgs.nixlore.dev>
References: <459753@nixpkgs.nixlore.dev> <459753.patch.e32ee5ac16e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459753#discussion_r3105092473
X-GitHub-Login: snoweuph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/some-sass-language-server/package.nix b/pkgs/by-name/so/some-sass-language-server/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  buildNpmPackage,
> +  pkg-config,
> +  libsecret,
> +  stdenv,
> +}:
> +buildNpmPackage rec {

I'm pretty sure `rec` is discouraged. use

`buildNpmPackage (finalAttrs: {` instead, than you can do `finalAttrs.version`
