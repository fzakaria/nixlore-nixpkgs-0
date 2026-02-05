From: "ethnt" <ethnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Thu, 05 Feb 2026 04:18:49 +0000
Message-ID: <486972.c3850991030@nixpkgs.nixlore.dev>
In-Reply-To: <486972@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#issuecomment-3850991030
X-GitHub-Login: ethnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth Unfortunately, I don't think this is possible with the current hooks. Somewhere along the line the `node_modules` within the workspaces (`apps/**/node_modules`, `packages/**/node_modules`) are either not being created, or being removed, leading to missing dependencies.

I've tried setting `pnpmWorkspaces`, but I don't think that will affect the `npmHooks`. I've also tried setting `pnpmInstallFlags = [ "--shamefully-hoist" ]`, but that leads to errors like these running the executable:

```
Error [ERR_MODULE_NOT_FOUND]: Cannot find module '/nix/store/22lf7n7i0yhx1rrddyp1dj60vsqqw521-tracearr-1.4.12/lib/node_modules/tracearr/node_modules/@tracearr/shared/dist/index.js' imported from /nix/store/22lf7n7i0yhx1rrddyp1dj60vsqqw521-tracearr-1.4.12/lib/node_modules/tracearr/apps/server/dist/index.js
```

Any guidance here would be appreciated! This seems to be the first time `npmHooks` are being used with a package that has pnpm workspaces, so it's possible that some other work is needed outside of this package.
