From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse, clickhouse-lts: fix versioning
Date: Tue, 04 Nov 2025 01:02:49 +0000
Message-ID: <458287.c3483262130@nixpkgs.nixlore.dev>
In-Reply-To: <458287@nixpkgs.nixlore.dev>
References: <458287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458287#issuecomment-3483262130
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
➜  nixpkgs git:(fix-clickhouse-versioning) nixpkgs-review pr 458287

================================================================================
PR #458287: clickhouse, clickhouse-lts: fix versioning
================================================================================
Author: thevar1able
Branch: thevar1able:fix-clickhouse-versioning -> NixOS:master
State: open
Status: Draft

Description:
----------------------------------------
<!--
^ Please summarise the changes you have done and explain why they are necessary here ^

For package updates please link to a changelog or describe changes, this helps your fellow maintainers discover breaking updates.
For new packages please briefly describe the package or provide a link to its homepage.
-->

Fixes https://github.com/ClickHouse/ClickHouse/issues/89091.
Also fixes an issue where updater script would pick up LTS with lower version for stable package, just because it was released later.

## Things done

<!-- Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers. -->

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-r

... (truncated)
----------------------------------------

Files changed (4 files):
  - pkgs/by-name/cl/clickhouse/generic.nix
  - pkgs/by-name/cl/clickhouse/lts.nix
  - pkgs/by-name/cl/clickhouse/package.nix
  - pkgs/by-name/cl/clickhouse/update.sh

----------------------------------------
Diff preview (showing first 500 lines):
----------------------------------------
----------------------------------------
================================================================================

-> Fetching eval results from GitHub actions
...Results are not (yet) available. Retrying in 10s
..................
-> Successfully fetched rebuilds: no local evaluation needed
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs c5c97f71d70f644068a9c04e47d3e8192b3b4a3c:refs/nixpkgs-review/0
remote: Enumerating objects: 11744, done.
remote: Counting objects: 100% (5647/5647), done.
remote: Compressing objects: 100% (1872/1872), done.
remote: Total 11744 (delta 4812), reused 3818 (delta 3775), pack-reused 6097 (from 3)
Receiving objects: 100% (11744/11744), 5.85 MiB | 15.37 MiB/s, done.
Resolving deltas: 100% (7156/7156), completed with 721 local objects.
From https://github.com/NixOS/nixpkgs
   0493c813e7d6..c5c97f71d70f  c5c97f71d70f644068a9c04e47d3e8192b3b4a3c -> refs/nixpkgs-review/0
$ git worktree add /home/thevar1able/.cache/nixpkgs-review/pr-458287/nixpkgs c5c97f71d70f644068a9c04e47d3e8192b3b4a3c
Preparing worktree (detached HEAD c5c97f71d70f)
Updating files: 100% (49618/49618), done.
HEAD is now at c5c97f71d70f Merge 64538a8c76d8c5e166d0ccfb558655518a3faa55 into 916beee55052baca0adfba56088cd4585d5a3a4e

$ nix build --file /nix/store/y3xpxlrzk171j3w8a0bl8m4y7l23wk3j-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/thevar1able/.cache/nixpkgs-review/pr-458287/nixpkgs nixpkgs-overlays=/tmp/tmpulf_rg1z' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/thevar1able/.cache/nixpkgs-review/pr-458287/nixpkgs --argstr nixpkgs-config-path /tmp/tmpxli_f7st.nix --argstr attrs-path /home/thevar1able/.cache/nixpkgs-review/pr-458287/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/458287
--------- Report for 'x86_64-linux' ---------
2 packages built:
clickhouse clickhouse-lts

Logs can be found under:
/home/thevar1able/.cache/nixpkgs-review/pr-458287/logs


$ /nix/store/qj39l35igj1mp503wzb7yl4lx919474w-nix-2.31.2/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/thevar1able/.cache/nixpkgs-review/pr-458287/nixpkgs --argstr nixpkgs-config-path /tmp/tmpxli_f7st.nix --argstr attrs-path /home/thevar1able/.cache/nixpkgs-review/pr-458287/attrs.nix --nix-path 'nixpkgs=/home/thevar1able/.cache/nixpkgs-review/pr-458287/nixpkgs nixpkgs-overlays=/tmp/tmpulf_rg1z' /nix/store/y3xpxlrzk171j3w8a0bl8m4y7l23wk3j-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-458287]$
exit
$ git worktree remove -f /home/thevar1able/.cache/nixpkgs-review/pr-458287/nixpkgs
➜  nixpkgs git:(fix-clickhouse-versioning) nix build .#clickhouse -v -L
➜  nixpkgs git:(fix-clickhouse-versioning) nix run .#clickhouse -- local
ClickHouse local version 25.9.4.58.

:) select * from system.build_options where name ilike '%version%'

SELECT *
FROM system.build_options
WHERE name ILIKE '%version%'

Query id: 64f6d703-a056-45c8-8b99-0198dacb9e58

    ┌─name─────────────────┬─value────────────────────────────────────┐
 1. │ VERSION_FULL         │ ClickHouse 25.9.4.58                     │
 2. │ VERSION_DESCRIBE     │ 25.9.4.58-stable                         │
 3. │ VERSION_INTEGER      │ 25009004                                 │
 4. │ VERSION_GITHASH      │ 08afb4f28eefe01513442c3647a2e00b703d5922 │
 5. │ VERSION_REVISION     │ 0                                        │
 6. │ CMAKE_VERSION        │ 4.1.2                                    │
 7. │ C_COMPILER_VERSION   │ 19.1.7                                   │
 8. │ CXX_COMPILER_VERSION │ 19.1.7                                   │
 9. │ OPENSSL_VERSION      │ 3.2.1                                    │
10. │ TZDATA_VERSION       │ 2025a                                    │
    └──────────────────────┴──────────────────────────────────────────┘

10 rows in set. Elapsed: 0.002 sec.

```
