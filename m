From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {coq,rocq}Packages.mk{Coq,Rocq}Derivation: move env variables into env for structuredAttrs
Date: Wed, 18 Mar 2026 19:54:20 +0000
Message-ID: <492142.rc2955875845@nixpkgs.nixlore.dev>
In-Reply-To: <492142.patch.8ad58c00a89c@nixpkgs.nixlore.dev>
References: <492142@nixpkgs.nixlore.dev> <492142.patch.8ad58c00a89c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492142#discussion_r2955875845
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/default.nix b/pkgs/build-support/coq/default.nix
> @@ -207,6 +208,15 @@ stdenv.mkDerivation (
> [...]
> +      env =
> +        optionalAttrs setCOQBIN {
> +          COQBIN = "${coq}/bin/";
> +        }
> +        // optionalAttrs (args ? useMelquiondRemake) {
> +          inherit COQUSERCONTRIB;
> +        }
> +        // (args.env or { });

Should the `args.env` be at the end (making the variables above overridable), or at the top?
