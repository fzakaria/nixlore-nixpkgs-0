From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prefetch-npm-deps: allow multiple lockfiles cached to a single cache
Date: Sun, 26 Jul 2026 01:05:42 +0000
Message-ID: <471535.c5081320539@nixpkgs.nixlore.dev>
In-Reply-To: <471535@nixpkgs.nixlore.dev>
References: <471535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471535#issuecomment-5081320539
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I put out a draft PR for the necessary rust change to fix this. But about API:

My thinking was to allow a new attribute on npm derivations.
```nix
npmLockFiles = "<shell-glob-expression>";
```
with a default of `"package.lock"`, to mimic current behavior.

Some builds calling `npm` from a subdirectory should then already work, I think, so that might be enough for the scope of this issue.

Follow-ups might address an analogous `npmProjects = "<shell-glob-expression>";` (default `.`) for `build-npm-package` hooks, in order to get the ignoreScripts->patchShebangs->rebuild behavior for each contained npm package.
