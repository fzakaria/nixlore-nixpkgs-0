From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AGENTS.md: add instructions for LLMs
Date: Tue, 06 Oct 2026 02:54:01 +0000
Message-ID: <570711.c6008370092@nixpkgs.nixlore.dev>
In-Reply-To: <570711@nixpkgs.nixlore.dev>
References: <570711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570711#issuecomment-6008370092
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Matrix thread :: https://matrix.to/#/!CTCrFzsBPYmDLmrja4:0upti.me/$VaREFlsVM_RniZfbTfyYyrPiuF_N7pTeWoBxVTD4pvI?via=nixos.org&via=matrix.org&via=tchncs.de

---

`nixpkgs-review`, not sure if this worked correctly but it didn't throw any errors


```bash 
[reap@jager:~/Desktop/nixpkgs]$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 570711 --eval local"

[...]

$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs --depth=2 09bc12e4f8225066c3c7f1aab3e6898a60659f61:refs/nixpkgs-review/0
remote: Enumerating objects: 5, done.
remote: Counting objects: 100% (5/5), done.
remote: Compressing objects: 100% (2/2), done.
remote: Total 2 (delta 1), reused 0 (delta 0), pack-reused 0 (from 0)
Unpacking objects: 100% (2/2), 960 bytes | 960.00 KiB/s, done.
From github.com:NixOS/nixpkgs
   a8d28492c0d4..09bc12e4f822  09bc12e4f8225066c3c7f1aab3e6898a60659f61 -> refs/nixpkgs-review/0
$ git worktree prune
$ git worktree add /home/reap/.cache/nixpkgs-review/pr-570711-3/nixpkgs a8d28492c0d4df59bf73a95473c26bf4cc5ca65e
Preparing worktree (detached HEAD a8d28492c0d4)
Updating files: 100% (54836/54836), done.
HEAD is now at a8d28492c0d4 Revert "treewide: drop unused lua input" (#570699)
Local evaluation for computing rebuilds
$ nix-eval-jobs --workers 7 --max-memory-size 2048 --no-instantiate --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/reap/.cache/nixpkgs-review/pr-570711-3/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3097343-1490419539/tmphbsbxehj' --no-allow-import-from-derivation --expr 'import /nix/store/a2xdyb7h8ffzribgcg8awpvp8bh3wfir-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/listPackages.nix { systems = builtins.fromJSON '"'"''"'"'["x86_64-linux"]'"'"''"'"'; pkgs = null; }'
$ git checkout 09bc12e4f8225066c3c7f1aab3e6898a60659f61
Previous HEAD position was a8d28492c0d4 Revert "treewide: drop unused lua input" (#570699)
HEAD is now at 09bc12e4f822 Merge 8a3a1a92ec39c3f05ccd8bb886e10743d3cda362 into a8d28492c0d4df59bf73a95473c26bf4cc5ca65e
$ nix-eval-jobs --workers 7 --max-memory-size 2048 --no-instantiate --meta --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/reap/.cache/nixpkgs-review/pr-570711-3/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3097343-1490419539/tmphbsbxehj' --no-allow-import-from-derivation --expr 'import /nix/store/a2xdyb7h8ffzribgcg8awpvp8bh3wfir-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/listPackages.nix { systems = builtins.fromJSON '"'"''"'"'["x86_64-linux"]'"'"''"'"'; pkgs = null; }'
--------- Impacted packages on 'x86_64-linux' ---------
$ nix-eval-jobs --workers 7 --max-memory-size 2048 --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/reap/.cache/nixpkgs-review/pr-570711-3/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3097343-1490419539/tmphbsbxehj' --no-allow-import-from-derivation --expr '(import /nix/store/a2xdyb7h8ffzribgcg8awpvp8bh3wfir-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /tmp/nix-shell-3097343-1490419539/tmpmu7xl1h8; include-tests = false; })' --apply 'd: { inherit (d) exists broken; }'

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/570711
--------- Report for 'x86_64-linux' ---------
Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-570711-3/logs

$ /nix/store/2ndah67h0z5m31v2wkdmg2md4380ggr5-bash-interactive-5.3p15/bin/bash
```
