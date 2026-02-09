From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pikepdf: Make mupdf dependency optional
Date: Mon, 09 Feb 2026 19:23:38 +0000
Message-ID: <488659.rc2784152057@nixpkgs.nixlore.dev>
In-Reply-To: <488659.patch.50d031292926@nixpkgs.nixlore.dev>
References: <488659@nixpkgs.nixlore.dev> <488659.patch.50d031292926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488659#discussion_r2784152057
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
> @@ -38,14 +38,21 @@ buildPythonPackage rec {
> [...]
> +      {
> +        jbig2dec = lib.getExe' jbig2dec "jbig2dec";
> +        # replace with not-found path. This is okay, as this is only
> +        # called by Jupyter/iPython
> +        mutool = "mutool";
> +      }
> +      // lib.optionalAttrs withMupdf {
> +        mutool = lib.getExe' mupdf-headless "mutool";

```suggestion
        mutool = if withMupdf lib.getExe' mupdf-headless "mutool" else "mutool";
```
