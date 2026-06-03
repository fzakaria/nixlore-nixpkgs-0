From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.*.nixpkgs-review: use lix's nix-eval-jobs
Date: Wed, 03 Jun 2026 08:12:22 +0000
Message-ID: <526938.c4610347512@nixpkgs.nixlore.dev>
In-Reply-To: <526938@nixpkgs.nixlore.dev>
References: <526938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526938#issuecomment-4610347512
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot agree to it being less broken like this. In my tests the unfixed warns more, but at least works, while this terminates with an error (due to `--apply`) not being supported. Am I missing something?

This is how it fails for me:

```
-> Fetching eval results from GitHub actions
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs 33ba9e570e590ee0a504f474586463d1ab7b96bc:refs/nixpkgs-review/0
$ git worktree prune
$ git worktree add /Users/dwt/.cache/nixpkgs-review/pr-526938-1/nixpkgs 33ba9e570e590ee0a504f474586463d1ab7b96bc
Bereite Arbeitsverzeichnis vor (losgelöster HEAD 33ba9e570e59)
Aktualisiere Dateien: 100% (52735/52735), fertig.
HEAD ist jetzt bei 33ba9e570e59 Merge ac7cca77f8bdac98d4f1d278f9b831284eae5925 into b231e899933ba9bc9d6852511768da9ec64ce56d
$ nix-eval-jobs --workers 1 --max-memory-size 4096 --no-instantiate --extra-experimental-features 'nix-command no-url-literals' --nix-path 'nixpkgs=/Users/dwt/.cache/nixpkgs-review/pr-526938-1/nixpkgs nixpkgs-overlays=/var/folders/hc/ss_swh2s7rscgx4402mjxtv00000gn/T/tmp7dcsrixe' --no-allow-import-from-derivation --expr '(import /nix/store/srw75zl154hwyjhivixanfs4bwzvbh6v-nixpkgs-review-3.8.0/lib/python3.13/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /var/folders/hc/ss_swh2s7rscgx4402mjxtv00000gn/T/tmp8c0i6xbp; })' --apply 'd: { inherit (d) exists broken; }'
warning: unknown experimental feature 'no-url-literals'
error: unrecognised flag '--apply'
Try 'nix-eval-jobs --help' for more information.
https://github.com/NixOS/nixpkgs/pull/526938 failed to build: nix-eval-jobs --workers 1 --max-memory-size 4096 --no-instantiate --extra-experimental-features nix-command no-url-literals --nix-path nixpkgs=/Users/dwt/.cache/nixpkgs-review/pr-526938-1/nixpkgs nixpkgs-overlays=/var/folders/hc/ss_swh2s7rscgx4402mjxtv00000gn/T/tmp7dcsrixe --no-allow-import-from-derivation --expr (import /nix/store/srw75zl154hwyjhivixanfs4bwzvbh6v-nixpkgs-review-3.8.0/lib/python3.13/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /var/folders/hc/ss_swh2s7rscgx4402mjxtv00000gn/T/tmp8c0i6xbp; }) --apply d: { inherit (d) exists broken; } failed to run, /var/folders/hc/ss_swh2s7rscgx4402mjxtv00000gn/T/tmp8c0i6xbp was stored inspection
$ git worktree remove -f /Users/dwt/.cache/nixpkgs-review/pr-526938-1/nixpkgs
```
