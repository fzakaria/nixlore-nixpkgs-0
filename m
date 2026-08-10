From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/github-script: prep for typescript, convert check-target-branch
Date: Mon, 10 Aug 2026 23:23:45 +0000
Message-ID: <550500.rc3754163078@nixpkgs.nixlore.dev>
In-Reply-To: <550500.rc3748888440@nixpkgs.nixlore.dev>
References: <550500@nixpkgs.nixlore.dev> <550500.rc3748888440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550500#discussion_r3754163078
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/check-target-branch.ts b/ci/github-script/check-target-branch.ts
> @@ -0,0 +1,231 @@
> [...]
> +const { classify, split } = require('../supportedBranches.js')
> +const { readFile } = require('node:fs/promises')
> +const { postReview, dismissReviews } = require('./reviews.js')
> +
> +const reviewKey = 'check-target-branch'
> +
> +type ChangedPaths = {
> +	attrdiff: {

On reflection, I consider this to be a latent consistency issue in our formatting rules; renaming a `.js` file to `.ts` should not require reformatting its indentation!

After investigating, `.editorconfig` configures indentation rules for `.js`, but not `.ts`. `treefmt` enforces that via `biome` & `editorconfig-checker`.

In my testing, we can avoid any re-formatting (treewide) with the following patch:
```diff
commit 4ebb2812232c6376e25e6f4158deeba737979a9d
Author: Matt Sturgeon <matt@sturgeon.me.uk>
Date:   Tue Aug 11 00:43:17 2026 +0100

    editorconfig: indent TS the same as JS

diff --git a/.editorconfig b/.editorconfig
index 3a2159d33734..4f4cde184f5d 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -23,15 +23,15 @@ insert_final_newline = false
 
 # see https://nixos.org/nixpkgs/manual/#chap-conventions
 
-[*.{bash,css,js,json,lock,md,nix,pl,pm,py,rb,sh,xml}]
+[*.{bash,css,js,json,lock,md,nix,pl,pm,py,rb,sh,ts,xml}]
 indent_style = space
 
 # Match docbook files, set indent width of one
 [*.xml]
 indent_size = 1
 
-# Match json/lockfiles/markdown/nix/ruby files, set indent width of two
-[*.{js,json,lock,md,nix,rb}]
+# Match js/json/lockfiles/markdown/nix/ruby/ts files, set indent width of two
+[*.{js,json,lock,md,nix,rb,ts}]
 indent_size = 2
 
 # Match all the Bash code in Nix files, set indent width of two
```
