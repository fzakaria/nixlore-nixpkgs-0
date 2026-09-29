From: "salehihassen" <salehihassen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: 6.2.0-30 -> 6.3.0-48
Date: Tue, 29 Sep 2026 03:32:39 +0000
Message-ID: <567247.c5883099298@nixpkgs.nixlore.dev>
In-Reply-To: <567247@nixpkgs.nixlore.dev>
References: <567247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567247#issuecomment-5883099298
X-GitHub-Login: salehihassen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi output from nixpkgs-review
```
[saleh@j2:nixpkgs] (update-d) $ nix run 'nixpkgs#nixpkgs-review' -- pr 567247 \
  --additional-package displaylink \
  --extra-nixpkgs-config '{ allowUnfree = true; }' \
  --no-shell --print-result

================================================================================
PR #567247: displaylink: 6.2.0-30 -> 6.3.0-48
================================================================================
Author: salehihassen
Branch: salehihassen:update-displaylink -> NixOS:master
State: open

Description:
----------------------------------------
Assisted-by: Codex CLI, GPT-6-Sol

Version bump update displaylink package from 6.2.0-30 to 6.3.0-48, a display link manager used for some docking stations to connect peripherals and monitors.

Release notes from Synaptics: https://www.synaptics.com/sites/default/files/release_notes/2026-06/DisplayLink%20USB%20Graphics%20Software%20for%20Ubuntu6.3-Release%20Notes.txt

Heavily based off of a previous PR performing a version bump: https://github.com/NixOS/nixpkgs/pull/447963

other PRs related to displaylink I may need to keep an eye on
- all: https://github.com/NixOS/nixpkgs/pulls?q=displaylink+is%3Aopen
- open: https://github.com/NixOS/nixpkgs/pulls?q=displaylink+is%3Aopen

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.

... (truncated)
----------------------------------------

Files changed (1 files):
  - pkgs/os-specific/linux/displaylink/default.nix
================================================================================

Non-default --extra-nixpkgs-config provided.
Falling back to local evaluation
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs ef1500ba2d3638b5c49ea6201113fd04fb4debc4:refs/nixpkgs-review/0
$ git worktree prune
$ git worktree add /home/saleh/.cache/nixpkgs-review/pr-567247-4/nixpkgs 46f87a0f8d923f3b5bc7eb1e76969cf76a7dfc81
Preparing worktree (detached HEAD 46f87a0f8d92)
Updating files: 100% (54586/54586), done.
HEAD is now at 46f87a0f8d92 bacon: 3.25.0 -> 3.26.0 (#567166)
Local evaluation for computing rebuilds
$ nix-eval-jobs --workers 2 --max-memory-size 2048 --no-instantiate --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/saleh/.cache/nixpkgs-review/pr-567247-4/nixpkgs nixpkgs-overlays=/tmp/tmp3zj0i6eb' --no-allow-import-from-derivation --expr 'import /nix/store/a2xdyb7h8ffzribgcg8awpvp8bh3wfir-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/listPackages.nix { systems = builtins.fromJSON '"'"''"'"'["x86_64-linux"]'"'"''"'"'; pkgs = null; }'
$ git checkout ef1500ba2d3638b5c49ea6201113fd04fb4debc4
Previous HEAD position was 46f87a0f8d92 bacon: 3.25.0 -> 3.26.0 (#567166)
HEAD is now at ef1500ba2d36 Merge 4963f015b0021fd12508316140e458f66c6d94c6 into 46f87a0f8d923f3b5bc7eb1e76969cf76a7dfc81
$ nix-eval-jobs --workers 2 --max-memory-size 2048 --no-instantiate --meta --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/saleh/.cache/nixpkgs-review/pr-567247-4/nixpkgs nixpkgs-overlays=/tmp/tmp3zj0i6eb' --no-allow-import-from-derivation --expr 'import /nix/store/a2xdyb7h8ffzribgcg8awpvp8bh3wfir-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/listPackages.nix { systems = builtins.fromJSON '"'"''"'"'["x86_64-linux"]'"'"''"'"'; pkgs = null; }'
--------- Impacted packages on 'x86_64-linux' ---------
1 package updated:
displaylink (6.2.0-30 → 6.3.0-48)

$ nix-eval-jobs --workers 2 --max-memory-size 2048 --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/saleh/.cache/nixpkgs-review/pr-567247-4/nixpkgs nixpkgs-overlays=/tmp/tmp3zj0i6eb' --no-allow-import-from-derivation --expr '(import /nix/store/a2xdyb7h8ffzribgcg8awpvp8bh3wfir-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /tmp/tmp8nc0ugtw; include-tests = false; })' --apply 'd: { inherit (d) exists broken; }'
$ nix build --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/saleh/.cache/nixpkgs-review/pr-567247-4/nixpkgs nixpkgs-overlays=/tmp/tmp3zj0i6eb' --no-allow-import-from-derivation --no-link --keep-going --stdin --option build-use-sandbox relaxed
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/567247
--------- Report for 'x86_64-linux' ---------
1 package built:
displaylink

Logs can be found under:
[/home/saleh/.cache/nixpkgs-review/pr-567247-4/logs](file://j2/home/saleh/.cache/nixpkgs-review/pr-567247-4/logs)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567247 --extra-nixpkgs-config '{ allowUnfree = true; }' --additional-package displaylink`
Commit: `4963f015b0021fd12508316140e458f66c6d94c6`

---
### `x86_64-linux`
<details>
  <summary>✅ 1 package built:</summary>
  <ul>
    <li>displaylink</li>
  </ul>
</details>


$ git worktree remove -f /home/saleh/.cache/nixpkgs-review/pr-567247-4/nixpkgs
```
