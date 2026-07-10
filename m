From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Delete duplicated code and make mkCoqDerivation a wrapper on top of mkRocqDerivation
Date: Fri, 10 Jul 2026 18:29:19 +0000
Message-ID: <537856.rc3561167114@nixpkgs.nixlore.dev>
In-Reply-To: <537856.patch.0235b9517ea7@nixpkgs.nixlore.dev>
References: <537856@nixpkgs.nixlore.dev> <537856.patch.0235b9517ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537856#discussion_r3561167114
X-GitHub-Login: CohenCyril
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

We could set both here, just in case.
