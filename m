From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf: fix build for swig 4.5
Date: Mon, 23 Nov 2026 22:59:20 +0000
Message-ID: <592243.rc4673168162@nixpkgs.nixlore.dev>
In-Reply-To: <592243.patch.be9a5fc07e38@nixpkgs.nixlore.dev>
References: <592243@nixpkgs.nixlore.dev> <592243.patch.be9a5fc07e38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592243#discussion_r4673168162
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
> @@ -64,10 +64,16 @@ buildPythonPackage (finalAttrs: {
> [...]
> -      name = "extract_objects(): avoid path escape from directory";
> +      name = "extract_objects-avoid-path-escape-from-directory";
>        url = "https://github.com/pymupdf/PyMuPDF/commit/b2c8f3a859fed35c379a44df566f770dc3e18605.patch";
>        hash = "sha256-YW1UtGhDJh69YKPCtZS7MqsisbltEKZeGMFU3RUQVHw=";
>      })
> +    # SWIG 4.5 dropped Py2 compatibility macros; pymupdf patched its code accordingly
> +    (fetchpatch {
> +      name = "swig-4.5-compat";

```suggestion
      name = "swig-4.5-compat.patch";
```
