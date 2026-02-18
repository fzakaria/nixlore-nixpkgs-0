From: "jozuas" <jozuas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.21.8
Date: Wed, 18 Feb 2026 11:18:50 +0000
Message-ID: <477892.c3920238253@nixpkgs.nixlore.dev>
In-Reply-To: <477892@nixpkgs.nixlore.dev>
References: <477892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477892#issuecomment-3920238253
X-GitHub-Login: jozuas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucperkins

Builds on my NixOS machine now!
```
[nix-shell:~/nixpkgs]$ nixpkgs-review pr 477892

================================================================================
PR #477892: postgresqlPackages.pg_search: init at 0.21.8
================================================================================
Author: lucperkins
Branch: lucperkins:pg_search -> NixOS:master
State: open

Description:
----------------------------------------
Adds the [pg_search](https://github.com/paradedb/paradedb/tree/main/pg_search) Postgres extension to Nixpkgs.

Built on macOS with `sandbox = true`.

In addition to the standard test items listed below, I've used this extension successfully in Postgres inside a Nix dev shell.

**Note**: this was originally attempted in #460095 but there was a bug in one of `pg_search`'s dependencies (Lindera) that made it un-buildable in the Nix sandbox (namely `build.rs` files that fetched tarballs from the open Internet in a way that couldn't be turned off). That bug has been fixed, and so I'm re-attempting.

<!--
^ Please summarise the changes you have done and explain why they are necessary here ^

For package updates please link to a changelog or describe changes, this helps your fellow maintainers discover breaking updates.
For new packages please briefly describe the package or provide a link to its homepage.
-->

## Things done

<!-- Please check what applies. Note that these a

... (truncated)
----------------------------------------

Files changed (1 files):
  - pkgs/servers/sql/postgresql/ext/pg_search.nix
================================================================================

No GitHub token provided via GITHUB_TOKEN variable.
Falling back to local evaluation.
Tip: Install the `gh` command line tool and run `gh auth login` to authenticate.
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs af94ead39e0345ec663f3dd4ef8eef209b25123e:refs/nixpkgs-review/0
remote: Enumerating objects: 15, done.
remote: Counting objects: 100% (12/12), done.
remote: Compressing objects: 100% (4/4), done.
remote: Total 15 (delta 8), reused 8 (delta 8), pack-reused 3 (from 1)
Unpacking objects: 100% (15/15), 6.70 KiB | 686.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 + 949d722f5f32...af94ead39e03 af94ead39e0345ec663f3dd4ef8eef209b25123e -> refs/nixpkgs-review/0  (forced update)
$ git worktree add /home/jnorkus/.cache/nixpkgs-review/pr-477892-2/nixpkgs 90a2ba07a92d54caf86beeb916d4c0f41e7685f4
Preparing worktree (detached HEAD 90a2ba07a92d)
Updating files: 100% (51095/51095), done.
HEAD is now at 90a2ba07a92d monoDLLFixer: set pname and version (#491691)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/jnorkus/.cache/nixpkgs-review/pr-477892-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3525175-3534930365/tmp9v8h_4r1 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git checkout af94ead39e0345ec663f3dd4ef8eef209b25123e
Previous HEAD position was 90a2ba07a92d monoDLLFixer: set pname and version (#491691)
HEAD is now at af94ead39e03 Merge 36379a7ac35fdee03e71c2744f53ab92d48b3d8f into 90a2ba07a92d54caf86beeb916d4c0f41e7685f4
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/jnorkus/.cache/nixpkgs-review/pr-477892-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3525175-3534930365/tmp9v8h_4r1 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
5 packages added:
postgresql16Packages.pg_search (init at 0.21.8) postgresql18Packages.pg_search (init at 0.21.8) postgresql15Packages.pg_search (init at 0.21.8) postgresql17Packages.pg_search (init at 0.21.8) postgresql14Packages.pg_search (init at 0.21.8)

1 package updated:
nixpkgs-manual

warning: ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user

$ nix build --file /nix/store/ihslwbxj0y8jv0730zn2qna5vjn90pl3-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/jnorkus/.cache/nixpkgs-review/pr-477892-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3525175-3534930365/tmp9v8h_4r1' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/jnorkus/.cache/nixpkgs-review/pr-477892-2/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-3525175-3534930365/tmp60l97nae.nix --argstr attrs-path /home/jnorkus/.cache/nixpkgs-review/pr-477892-2/attrs.nix
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/477892
--------- Report for 'x86_64-linux' ---------
6 packages built:
nixpkgs-manual postgresql14Packages.pg_search postgresql15Packages.pg_search postgresql16Packages.pg_search postgresql17Packages.pg_search postgresql18Packages.pg_search

Logs can be found under:
/home/jnorkus/.cache/nixpkgs-review/pr-477892-2/logs


$ /nix/store/n5s95aq6my065mxv8nywdp24afqmk48q-nix-2.31.2/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/jnorkus/.cache/nixpkgs-review/pr-477892-2/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-3525175-3534930365/tmp60l97nae.nix --argstr attrs-path /home/jnorkus/.cache/nixpkgs-review/pr-477892-2/attrs.nix --nix-path 'nixpkgs=/home/jnorkus/.cache/nixpkgs-review/pr-477892-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3525175-3534930365/tmp9v8h_4r1' /nix/store/ihslwbxj0y8jv0730zn2qna5vjn90pl3-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-477892-2]$
```
