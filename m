From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.5
Date: Wed, 23 Sep 2026 12:57:16 +0000
Message-ID: <566176.c5795251984@nixpkgs.nixlore.dev>
In-Reply-To: <566176@nixpkgs.nixlore.dev>
References: <566176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566176#issuecomment-5795251984
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing: blocked on pnpm.

Upstream app/package.json pins packageManager: pnpm@12.3.4 since v3.8.4, so this bump should move to pnpm_12 (nixpkgs pnpm_12 is that exact version). It cannot: fetchPnpmDeps fixupPhase runs jq over every *.json in the pnpm store, and pnpm 12 materializes package-internal JSONC files (tsconfig.json, .vscode/launch.json) into the store on aarch64-darwin, so the pnpmDeps FOD fails there (verified in CI: pnpm_12 red on aarch64-darwin, green with pnpm_11; linux is unaffected either way). pnpmDeps is a single FOD shared by both platforms, so darwin red means no darwin client.

Not worth shipping a version bump pinned back to pnpm_11 just to work around a fetcher bug. Reopen once fetchPnpmDeps stops running jq over package-internal JSON, or pnpm 12 stops materializing those files.
