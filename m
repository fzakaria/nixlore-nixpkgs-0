From: "linusemr618" <linusemr618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Fri, 02 Oct 2026 22:57:41 +0000
Message-ID: <557198.c5962776944@nixpkgs.nixlore.dev>
In-Reply-To: <557198@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#issuecomment-5962776944
X-GitHub-Login: linusemr618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news: I found out that the missing dependencies weren't a bun limitation. The real problem is that `cli/bun.lock` at `cli/v0.8.0` is stale and lacks the `optionalDependencies` of `client/js`. Upstream has already fixed this on `main`, so the patch can probably be dropped with the next CLI release.

Changes:
- The patch now only touches `cli/bun.lock`.
- One `node_modules` symlink at the source root replaces the two per-directory ones (same build output).
- `CLI_APP_VERSION_NAME = "cli-drive-nixos"`, as `cli/README.md` suggests for distro packages.
- Added `update.sh` (LLM-assisted) for `version`, `jsVersion` and the `nodeModules` hashes.

Only tested on x86_64-linux but the hash has still been the same.
