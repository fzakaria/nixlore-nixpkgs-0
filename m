From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.updater: write json files instead of editing nix
Date: Mon, 12 Oct 2026 04:03:26 +0000
Message-ID: <573007.c6117526141@nixpkgs.nixlore.dev>
In-Reply-To: <573007@nixpkgs.nixlore.dev>
References: <573007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573007#issuecomment-6117526141
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we sure this works with the detection in CI?

Good question! There is still a relevant TODO comment in `bot.ts`: https://github.com/NixOS/nixpkgs/blob/bd32d225171657e764c052a7c09f91679c4d0195/ci/github-script/bot.ts#L464-L466

However, that's talking about a scenario where the eval comparison artifact has expired (on an old/stale PR)...

---

Currently, we derive maintainers to ping from the eval comparison: https://github.com/NixOS/nixpkgs/blob/5c802b29c5cd56bc6e6bf1c3a6321c6cef4073b2/ci/github-script/bot.ts#L525-L530

Currently, the eval comparison infers maintainers from _both_ changed files and changed derivations: https://github.com/NixOS/nixpkgs/blob/5c802b29c5cd56bc6e6bf1c3a6321c6cef4073b2/ci/eval/compare/maintainers.nix#L1-L3

The eval comparison **is aware of by-name** for determining who maintains 'changed files': https://github.com/NixOS/nixpkgs/blob/5c802b29c5cd56bc6e6bf1c3a6321c6cef4073b2/ci/eval/compare/maintainers.nix#L90-L101

So this _should_ have no effect on review requests.
