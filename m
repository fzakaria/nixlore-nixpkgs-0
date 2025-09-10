From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archipelago: avoid bwrap
Date: Wed, 10 Sep 2025 22:20:18 +0000
Message-ID: <441078.c3276722250@nixpkgs.nixlore.dev>
In-Reply-To: <441078@nixpkgs.nixlore.dev>
References: <441078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441078#issuecomment-3276722250
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Hmm it seems getting `nix run nixpkgs#nixpkgs-review pr 441078` to succeed while `master` is being updated is quite difficult.~~
```sh
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs --depth=1 6a8001ad9d5ebc7abf94bd671f3821bb32db318a:refs/nixpkgs-review/0 e65c8581a21d68ed6534684efa151ae71ba280b0:refs/nixpkgs-review/1
remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
From https://github.com/NixOS/nixpkgs
 + 9c2d50309...6a8001ad9 6a8001ad9d5ebc7abf94bd671f3821bb32db318a -> refs/nixpkgs-review/0  (forced update)
$ git worktree add /home/chris/.cache/nixpkgs-review/pr-441078-2/nixpkgs 6a8001ad9d5ebc7abf94bd671f3821bb32db318a
Preparing worktree (detached HEAD 6a8001ad9)
Updating files: 100% (48996/48996), done.
HEAD is now at 6a8001ad9 opencode: 0.6.8 -> 0.7.1 (#441842)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/chris/.cache/nixpkgs-review/pr-441078-2/nixpkgs nixpkgs-overlays=/tmp/tmpb6s6i34p -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff e65c8581a21d68ed6534684efa151ae71ba280b0
fatal: refusing to merge unrelated histories
https://github.com/NixOS/nixpkgs/pull/441078 failed to build: Failed to merge e65c8581a21d68ed6534684efa151ae71ba280b0 into /home/chris/.cache/nixpkgs-review/pr-441078-2/nixpkgs. git merge failed with exit code 128
$ git worktree remove -f /home/chris/.cache/nixpkgs-review/pr-441078-2/nixpkgs
```
EDIT: Looks like the issue was I wasn't logged in with `github-cli` so it did weird stuff.
