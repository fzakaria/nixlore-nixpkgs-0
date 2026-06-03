From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: migrate to pyproject
Date: Wed, 03 Jun 2026 05:21:38 +0000
Message-ID: <527104.rc3346098066@nixpkgs.nixlore.dev>
In-Reply-To: <527104.patch.9f55fe2c3cc6@nixpkgs.nixlore.dev>
References: <527104@nixpkgs.nixlore.dev> <527104.patch.9f55fe2c3cc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527104#discussion_r3346098066
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulnix/package.nix b/pkgs/by-name/vu/vulnix/package.nix
> @@ -9,7 +9,7 @@
>  python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "vulnix";
>    version = "1.12.4";
> -  format = "setuptools";
> +  pyproject = true;

nit: with `pyproject = true`,  `setuptools` is now coming from `propagatedBuildInputs` rather than `build-system`. It may be cleaner to declare:

`build-system = [ setuptools ]`

and drop `setuptools` from `propagatedBuildInputs`.

I don't think this is merge-blocking, though.
