From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: invalidate Nix store paths used in version_string.inc
Date: Fri, 19 Sep 2025 00:39:18 +0000
Message-ID: <444123.c3310104825@nixpkgs.nixlore.dev>
In-Reply-To: <444123@nixpkgs.nixlore.dev>
References: <444123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444123#issuecomment-3310104825
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my checkout of `master`, I cherry-picked the commit by doing:
```console
git fetch origin staging
git cherry-pick a1180e40d32e45924680af7043cd429c5676bb60
```
Then I got the last two commits for master through `git log`:
```console
commit c64a37c8783480c85440de40ea72acde8f9a6fb1 (HEAD -> master)
Author: Connor Baker <ConnorBaker01@gmail.com>
Date:   Thu Sep 18 13:22:14 2025 -0700

    opencv: invalidate Nix store paths used in version_string.inc
    
    Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>

commit b5f632dc9ec4e78f07a25bc6ad6713bb9fcb59ea (upstream/master, origin/master, origin/HEAD)
Merge: fb12fee9f16f f557a5760d69
Author: Fabian Affolter <mail@fabian-affolter.ch>
Date:   Thu Sep 18 20:06:06 2025 +0000

    python3Packages.llama-index-graph-stores-neptune: 0.4.0 -> 0.4.1 (#443907)
```
Then I used those two commits to run `nixpkgs-review`:
```console
nixpkgs-review rev c64a37c8783480c85440de40ea72acde8f9a6fb1 --no-shell --branch b5f632dc9ec4e78f07a25bc6ad6713bb9fcb59ea
```
