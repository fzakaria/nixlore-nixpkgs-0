From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exo: 1.0.67 -> 1.0.68
Date: Sat, 28 Feb 2026 23:25:25 +0000
Message-ID: <494174.rc2868013069@nixpkgs.nixlore.dev>
In-Reply-To: <494174.rc2855888829@nixpkgs.nixlore.dev>
References: <494174@nixpkgs.nixlore.dev> <494174.rc2855888829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494174#discussion_r2868013069
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
> @@ -18,13 +18,13 @@
>    nix-update-script,
>  }:
>  let
> -  version = "1.0.67";
> +  version = "1.0.68";
>    src = fetchFromGitHub {
>      name = "exo";

I introduced it on purpose. Without this, the derivation name is `source`.
When updating, you reset the hashes of several "source" (FOD) derivations simultaneously, waiting for the failures to collect the new hashes.
By naming each FOD, it's easier to know which is which.
