From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultrastardx: on darwin
Date: Mon, 17 Aug 2026 18:23:36 +0000
Message-ID: <521960.c5318589968@nixpkgs.nixlore.dev>
In-Reply-To: <521960@nixpkgs.nixlore.dev>
References: <521960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521960#issuecomment-5318589968
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds fine when I check out your branch, but errors in nix-review with:

```
$ nix-eval-jobs --workers 1 --max-memory-size 4096 --no-instantiate --extra-experimental-features 'nix-command no-url-literals' --nix-path 'nixpkgs=/Users/dwt/.cache/nixpkgs-review/pr-521960-1/nixpkgs nixpkgs-overlays=/var/folders/hc/ss_swh2s7rscgx4402mjxtv00000gn/T/tmpuaqbt07f' --no-allow-import-from-derivation --expr '(import /nix/store/mqh6dd8q4r63ndhqi3vqyncs60v7lh5n-nixpkgs-review-3.9.0/lib/python3.14/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /var/folders/hc/ss_swh2s7rscgx4402mjxtv00000gn/T/tmpg77y_t5p; })' --apply 'd: { inherit (d) exists broken; }'
warning: unknown experimental feature 'lix-custom-sub-commands'
warning: unknown experimental feature 'pipe-operator'
warning: experimental feature 'no-url-literals' has been stabilized and renamed; use 'lint-url-literals = fatal' setting instead
warning: unknown setting 'log-format'
error:
       … in the left operand of the update (//) operator
         at /nix/store/mqh6dd8q4r63ndhqi3vqyncs60v7lh5n-nixpkgs-review-3.9.0/lib/python3.14/site-packages/nixpkgs_review/nix/evalAttrs.nix:67:3:
           66|   in
           67|   listToAttrs (concatMap getProperties attrs) // { recurseForDerivations = true; }
             |   ^
           68| ) (fromJSON (readFile attr-json))

       … while calling the 'listToAttrs' builtin
         at /nix/store/mqh6dd8q4r63ndhqi3vqyncs60v7lh5n-nixpkgs-review-3.9.0/lib/python3.14/site-packages/nixpkgs_review/nix/evalAttrs.nix:67:3:
           66|   in
           67|   listToAttrs (concatMap getProperties attrs) // { recurseForDerivations = true; }
             |   ^
           68| ) (fromJSON (readFile attr-json))

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'isDarwin' missing
       at /Users/dwt/.cache/nixpkgs-review/pr-521960-1/nixpkgs/pkgs/by-name/ul/ultrastardx/package.nix:72:24:
           71|   }
           72|   // lib.optionalAttrs stdenv.isDarwin {
             |                        ^
           73|     MACOSX_DEPLOYMENT_TARGET = "10.13";

```

Does that make any sense to you?
