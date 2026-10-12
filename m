From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] various: OCaml multiple outputs
Date: Mon, 12 Oct 2026 18:26:00 +0000
Message-ID: <567406.rc4251136492@nixpkgs.nixlore.dev>
In-Reply-To: <567406.patch.744f994f42d7@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev> <567406.patch.744f994f42d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406#discussion_r4251136492
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -83,8 +109,18 @@ lib.extendMkDerivation {
> [...]
> +          }
> +          # meta is often copied from another package, which may have other outputs.
> +          // lib.optionalAttrs (args.meta or { } ? outputsToInstall) {
> +            outputsToInstall = lib.intersectLists finalAttrs.outputs args.meta.outputsToInstall;
> +          };
> +      }
> +      // lib.optionalAttrs splitOutputs {
> +        # Dune packages that ship a configure script don't expect autoconf flags.

This didn't exist before, is conditionalized on `splitOutputs` (or `splitDev` in an earlier commit), but the comment is about autoconf flags. I don't understand why we got from there to conditionalizing `setOutputFlags` if `splitDev` / `splitOutputs` is true.

9ac1c25df8263358aceb105e95a64eba3ddc3b39 introduce this, but doesn't really explain why / how.
