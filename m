From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parsnip: update package name to `parsnip-cif`; parsnip-cif: fix build; parsnip-cif: add debtquity as maintainer; freud: update package name to `freud-analysis`; freud-analysis: fix build; freud-analysis: add debtquity as maintainer
Date: Wed, 28 Oct 2026 10:56:49 +0000
Message-ID: <579385.rc4399716401@nixpkgs.nixlore.dev>
In-Reply-To: <579385.patch.042a54b837eb@nixpkgs.nixlore.dev>
References: <579385@nixpkgs.nixlore.dev> <579385.patch.042a54b837eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579385#discussion_r4399716401
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/freud-analysis/default.nix b/pkgs/development/python-modules/freud-analysis/default.nix
> @@ -79,6 +80,7 @@ buildPythonPackage (finalAttrs: {
>      matplotlib
>      pytestCheckHook
>      sympy
> +    writableTmpDirAsHomeHook

This change is only removing a harmless matplotlib warning, that I wouldn't mind not avoid it, since it makes the dependency graph of Nixpkgs slightly more complex, and that warning is scarce throughout many check phases in Nixpkgs. In my version of this PR (which will be pushed shortly), I removed both of these instances of `writableTmpDirAsHomeHook` to make the changes minimal and concise.
