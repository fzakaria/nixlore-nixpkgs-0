From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gp-saml-gui: migrate to pyproject; use finalAttrs
Date: Sat, 13 Jun 2026 22:25:05 +0000
Message-ID: <530652.rc3408692367@nixpkgs.nixlore.dev>
In-Reply-To: <530652.patch.cd9c622f33b4@nixpkgs.nixlore.dev>
References: <530652@nixpkgs.nixlore.dev> <530652.patch.cd9c622f33b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530652#discussion_r3408692367
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gp-saml-gui/package.nix b/pkgs/by-name/gp/gp-saml-gui/package.nix
> @@ -9,10 +9,12 @@
> [...]
>    openconnect,
>  }:
> -python3Packages.buildPythonPackage rec {
> +python3Packages.buildPythonPackage (finalAttrs: {
>    pname = "gp-saml-gui";
> -  version = "0.1+20240731-${lib.strings.substring 0 7 src.rev}";
> -  format = "setuptools";
> +  version = "0.1+20240731-${lib.strings.substring 0 7 finalAttrs.src.rev}";

The version is not following our conventions, should be `0.1-unstable-2024-07-31`
