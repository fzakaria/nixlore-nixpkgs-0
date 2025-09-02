From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.138.1 -> 1.140.1
Date: Tue, 02 Sep 2025 18:23:02 +0000
Message-ID: <437776.c3246361262@nixpkgs.nixlore.dev>
In-Reply-To: <437776@nixpkgs.nixlore.dev>
References: <437776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437776#issuecomment-3246361262
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not? I think it mostly depends on how we'd do it and what we're actually looking for. `pnpmWorkspaces` in the config hook sets which workspaces to filter for when running `pnpm install`, effectively reducing the number of dependencies downloaded by `pnpm.fetchDeps`.

There are multiple ways to tackle this and I don't think there's one with a particular advantage over the others:
- first solution is what i suggested: doing `pnpm deploy` to install the required files and keep a big but singular bundle of npm packages at build-time, with a singular FOD hash to maintain
- another approach would be to use the workspaces, which could cut down build-time downloads for individual derivations (in this case server, web and cli) and then let pnpm's `configHook` run its own `installPhase` to bring `node_modules` to `$out`, and do our stuff, if required, in `postInstall`; though this way would require having a separate hash for each "component", in a similar fashion to how it was packaged before with npm

Again, I don't think there is a clear winner here, second solution is maybe a little more rigorous, so let me know what you think.

Also, I noticed you removed the `open-api/typescript-sdk` derivation, is there a reason for that?
