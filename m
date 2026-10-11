From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix npm workspace run-script binary resolution
Date: Sun, 11 Oct 2026 12:57:35 +0000
Message-ID: <563091.c6109261388@nixpkgs.nixlore.dev>
In-Reply-To: <563091@nixpkgs.nixlore.dev>
References: <563091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563091#issuecomment-6109261388
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requesting reviews: @winterqt (per the OWNERS routing in #563090) for the `buildNpmPackage` machinery this adjusts, @aduh95 for the nodejs package this patch ships in, and @lilyinstarlight as the original author of `node-npm-build-npm-package-logic.patch`.

In short: the patch currently prepends the whole ambient `PATH` ahead of `binPaths` under `NIX_NODEJS_BUILDNPMPACKAGE`, so nested `npm run --workspace` scripts resolve binaries from the parent's `node_modules/.bin`; this keeps the patch's node-gyp precedence while restoring npm's own ordering. A reproducer and patch-apply verification across nodejs 22/24/26 are in the description. Targets `staging` per CONTRIBUTING (mass rebuild).
