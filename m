From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.78 -> 1.0.104
Date: Sat, 22 Nov 2025 11:01:01 +0000
Message-ID: <460710.rc2553006314@nixpkgs.nixlore.dev>
In-Reply-To: <460710.rc2552910072@nixpkgs.nixlore.dev>
References: <460710@nixpkgs.nixlore.dev> <460710.rc2552910072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460710#discussion_r2553006314
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/relax-bun-version-check.patch b/pkgs/by-name/op/opencode/relax-bun-version-check.patch
> @@ -0,0 +1,29 @@
> [...]
> +--- a/packages/script/src/index.ts
> ++++ b/packages/script/src/index.ts
> +@@ -10,7 +10,7 @@ if (!expectedBunVersion) {
> + }
> +
> + if (process.versions.bun !== expectedBunVersion) {
> +-  throw new Error(`This script requires bun@${expectedBunVersion}, but you are using bun@${process.versions.bun}`)
> ++  console.warn(`Warning: This script expects bun@${expectedBunVersion}, but you are using bun@${process.versions.bun}`)

I agree. Though, for me applying a patch is much simpler than figuring out how to escape this line for it to work.
