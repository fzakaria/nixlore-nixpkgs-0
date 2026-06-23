From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wheezy-captcha: migrate to pyproject
Date: Tue, 23 Jun 2026 07:49:23 +0000
Message-ID: <534260.rc3457933373@nixpkgs.nixlore.dev>
In-Reply-To: <534260.rc3457909387@nixpkgs.nixlore.dev>
References: <534260@nixpkgs.nixlore.dev> <534260.rc3457909387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534260#discussion_r3457933373
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wheezy-captcha/default.nix b/pkgs/development/python-modules/wheezy-captcha/default.nix
> @@ -2,20 +2,25 @@
> [...]
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "wheezy.captcha";
>    version = "3.2.0";
> -  format = "setuptools";
> +  pyproject = true;
> +
> +  __structuredAttrs = true;

There is a push toward enabling `structuredAttrs` for all nixpkgs packages. This is a small step toward this goal. (https://github.com/NixOS/nixpkgs/issues/205690)
