From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf: fix build for swig 4.5
Date: Mon, 23 Nov 2026 20:26:36 +0000
Message-ID: <592243.rc4671558493@nixpkgs.nixlore.dev>
In-Reply-To: <592243.patch.be9a5fc07e38@nixpkgs.nixlore.dev>
References: <592243@nixpkgs.nixlore.dev> <592243.patch.be9a5fc07e38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592243#discussion_r4671558493
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
> @@ -68,6 +68,13 @@ buildPythonPackage (finalAttrs: {
>        url = "https://github.com/pymupdf/PyMuPDF/commit/b2c8f3a859fed35c379a44df566f770dc3e18605.patch";
>        hash = "sha256-YW1UtGhDJh69YKPCtZS7MqsisbltEKZeGMFU3RUQVHw=";
>      })
> +    # PyMuPDF 1.28.2 uses PyString_FromString, which only compiled because
> +    # SWIG <= 4.4 emitted Py2 compat macros; SWIG 4.5 removed them.
> +    (fetchpatch {
> +      name = "src/extra.i: fix for swig-4.5";

That's not an appropriate patch name.
```suggestion
      name = "swig-4.5-compat.patch";
```
