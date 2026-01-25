From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: fix build failure with -D_FORTIFY_SOURCE
Date: Sun, 25 Jan 2026 23:13:56 +0000
Message-ID: <483019.rc2726008190@nixpkgs.nixlore.dev>
In-Reply-To: <483019@nixpkgs.nixlore.dev>
References: <483019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483019#discussion_r2726008190
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
> @@ -124,6 +129,10 @@ stdenv.mkDerivation (finalAttrs: {
>      ./gscip-scip10.patch
>    ];
>  
> +  # Deactivating all tests for speed and to unblock the Python 3.14 build.

IIUC, you disable `doCheck` to fix the "python 3.14 build", but you disable the package itself on python>=3.14 above. Why doing both?
