From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Delete duplicated code and make mkCoqDerivation a wrapper on top of mkRocqDerivation
Date: Mon, 13 Jul 2026 13:31:12 +0000
Message-ID: <537856.rc3571030018@nixpkgs.nixlore.dev>
In-Reply-To: <537856.rc3561167114@nixpkgs.nixlore.dev>
References: <537856@nixpkgs.nixlore.dev> <537856.rc3561167114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537856#discussion_r3571030018
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rocq/default.nix b/pkgs/build-support/rocq/default.nix
> @@ -190,9 +197,10 @@ stdenv.mkDerivation (
>        inherit enableParallelBuilding;
>  
>        env =
> -        optionalAttrs setROCQBIN {
> +        optionalAttrs (setROCQBIN && !useCoq) {
>            ROCQBIN = "${rocq-core}/bin/";
>          }
> +        // optionalAttrs (setROCQBIN && useCoq) { COQBIN = "${rocq-core}/bin/"; }

FTR, this is exactly what I was doing in the previous version of this PR. This caused:
- the large rebuilds due to different derivations
- the build failure with `coqPackages_8_20.simple-io`.
