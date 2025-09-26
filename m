From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-language-server: fix empty node_modules directory
Date: Fri, 26 Sep 2025 07:10:35 +0000
Message-ID: <445975.c3337082437@nixpkgs.nixlore.dev>
In-Reply-To: <445975@nixpkgs.nixlore.dev>
References: <445975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445975#issuecomment-3337082437
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping and apologies for breaking it, I'll also check on other packages. For now this hotfix is fine by me, but it increases the closure size from 39M to 258M, so preferably we should delete unnecessary node modules.

Looks like when this package was migrated to using `pnpm.fetchDeps` in 269b5cf9cb7e which added `pnpm prune --prod` (which should remove all the devDependencies), it did nothing and acted like it wasn't there (the closure size was 322M). The reason for doing nothing is the CLI asked a confirmation prompt which was automatically declined, I added `CI=true` so it doesn't ask that prompt and actually executes the prune.

I skimmed at little at upstream's dependencies and devDependencies in `package.json`, `packages/language-server/package.json` and `pnpm-lock.yaml` and they correctly have `@volar/language-server` in the dependencies. I also see that the `lib/language-tools/packages/language-server/node_modules` folder is empty, but without pruning it's full of devDependencies that should be unused. I'll continue debugging on why pruning breaks the package soon.
