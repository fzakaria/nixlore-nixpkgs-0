From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Sun, 04 Oct 2026 18:38:03 +0000
Message-ID: <569968.c5983142440@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-5983142440
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpm_11 can't update past 11.27.0 :/

11.27.1 somehow makes pnpm reinstall deps, bypassing the local store (trying to fetch crap from the npm registry)

After some later version, it just fails with the following instead:

```
misskey> Running phase: buildPhase
misskey> [WARN] The "pnpm" field in package.json is no longer read by pnpm. The following keys were ignored: "pnpm.packageExtensions". See https://pnpm.io/settings for the new home of each setting.
misskey> [ERR_PNPM_VERIFY_DEPS_BEFORE_RUN] Your node_modules are out of sync with your lockfile, and installing would drop "pnpm.packageExtensions" from the lockfile, because the "pnpm" field in package.json is no longer read by pnpm
misskey> 
misskey> Move these settings to pnpm-workspace.yaml (see https://pnpm.io/settings), then run "pnpm install".
```
