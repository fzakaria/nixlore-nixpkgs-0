From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove remaining 'with [a-zA-Z]*lib;' from pkgs
Date: Sun, 21 Dec 2025 20:10:56 +0000
Message-ID: <473062.rc2638076749@nixpkgs.nixlore.dev>
In-Reply-To: <473062.patch.c539fa85e319@nixpkgs.nixlore.dev>
References: <473062@nixpkgs.nixlore.dev> <473062.patch.c539fa85e319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473062#discussion_r2638076749
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/RustExtraction/default.nix b/pkgs/development/coq-modules/RustExtraction/default.nix
> @@ -25,15 +24,14 @@ mkCoqDerivation {
> [...]
>          coq.coq-version
>          metacoq.version
>        ]
>        [
> -        (case (range "8.20" "9.0") (range "1.3.2" "1.3.4") "0.1.1")
> -        (case (range "8.17" "8.19") (range "1.3.1" "1.3.3") "0.1.0")
> +        (case (lib.versions.range "8.20" "9.0") (lib.versions.range "1.3.2" "1.3.4") "0.1.1")
> +        (case (lib.versions.range "8.17" "8.19") (lib.versions.range "1.3.1" "1.3.3") "0.1.0")

I think you might want to add a `inherit (lib.versions) range` in the let block below the `case =` for all the coq-modules, because the added prefix really impacts readability of these carefully designed lines.
