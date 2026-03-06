From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k2pdfopt: init at 2.55 (again/fix build)
Date: Fri, 06 Mar 2026 19:21:52 +0000
Message-ID: <487457.rc2897452822@nixpkgs.nixlore.dev>
In-Reply-To: <487457.patch.5dca0b790fb6@nixpkgs.nixlore.dev>
References: <487457@nixpkgs.nixlore.dev> <487457.patch.5dca0b790fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487457#discussion_r2897452822
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k2/k2pdfopt/package.nix b/pkgs/by-name/k2/k2pdfopt/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  ]
> +  ++ lib.optional enableGSL gsl
> +  ++ lib.optional enableGhostScript ghostscript
> +  ++ lib.optional enableMuPDF mupdf
> +  ++ lib.optional enableDJVU djvulibre
> +  ++ lib.optional enableLeptonica leptonica;
> +
> +  cmakeFlags = [ "-DCMAKE_C_FLAGS=-I${finalAttrs.src}/include_mod" ];

```suggestion
  cmakeFlags = [ (lib.cmakeFeature "CMAKE_C_FLAGS" "-I${finalAttrs.src}/include_mod") ];
```
