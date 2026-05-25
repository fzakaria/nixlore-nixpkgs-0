From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {coq,rocq}Packages.mk{Coq,Rocq}Derivation: move env variables into env for structuredAttrs
Date: Mon, 25 May 2026 14:52:49 +0000
Message-ID: <492142.rc3298784619@nixpkgs.nixlore.dev>
In-Reply-To: <492142.rc2955875845@nixpkgs.nixlore.dev>
References: <492142@nixpkgs.nixlore.dev> <492142.rc2955875845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492142#discussion_r3298784619
X-GitHub-Login: MattSturgeon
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

I think that's open to interpretation.

It depends on who should have the final say for `COQBIN` and `COQUSERCONTRIB`'s values; `args.COQBIN` or `setCOQBIN`; `args.COQUSERCONTRIB` or `useMelquiondRemake`?

Or should we we warning/throwing when there is a conflict? We don't _usually_ do that in nixpkgs, but it would be more explicit if you think this is prone to user error.
