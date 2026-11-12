From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: 3.3.16 -> 3.3.17
Date: Thu, 12 Nov 2026 11:53:45 +0000
Message-ID: <586830.c6822872559@nixpkgs.nixlore.dev>
In-Reply-To: <586830@nixpkgs.nixlore.dev>
References: <586830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586830#issuecomment-6822872559
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to diffoscope, it appears the darwin pnpmDeps has an extra empty directory inside `pnpm-store.tar.zst`:
```
+dr-xr-xr-x   0        0        0        0 1980-01-01 00:00:00.000000 ./v11/links/
```

Bumping this to use `fetcherVersion = 5` seems to produce the same hash on both systems.

However, the build still fails, even if I downgrade to 3.3.16, due to:
```
etherpad-lite> Finished pnpmConfigHook
etherpad-lite> Running phase: buildPhase
etherpad-lite> $ pnpm --filter admin run build-copy && pnpm --filter ui run build-copy
etherpad-lite> $ pnpm gen:api && tsc && vite build --outDir ../src/templates/admin --emptyOutDir
etherpad-lite> $ node scripts/gen-api.mjs
etherpad-lite> /nix/var/nix/builds/nix-28261-2419161414/source/admin/node_modules/.bin/tsx: line 30: sed: command not found
etherpad-lite> /nix/var/nix/builds/nix-28261-2419161414/source/admin/node_modules/.bin/tsx: line 50: cd: : No such file or directory
etherpad-lite> dump-spec.ts failed with exit code 1
etherpad-lite> [ELIFECYCLE] Command failed with exit code 1.
etherpad-lite> [ELIFECYCLE] Command failed with exit code 1.
etherpad-lite> Error: ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL
etherpad-lite>
etherpad-lite>   x "pnpm recursive run" failed in /nix/var/nix/builds/nix-28261-2419161414/
etherpad-lite>   | source/admin
etherpad-lite>
etherpad-lite> [ELIFECYCLE] Command failed with exit code 1.
```

I don't know enough about darwin to say for sure, maybe it's just the nix-community builder I'm using :shrug: 

I've opened https://github.com/NixOS/nixpkgs/pull/587154 to update the fetcherVersion, let's see...
