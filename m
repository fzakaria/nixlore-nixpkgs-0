From: "hfxbse" <hfxbse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_papra_26.4.0_=E2=86=92_26.5.0?=
Date: Fri, 12 Jun 2026 22:48:38 +0000
Message-ID: <530865.c4696087704@nixpkgs.nixlore.dev>
In-Reply-To: <530865@nixpkgs.nixlore.dev>
References: <530865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530865#issuecomment-4696087704
X-GitHub-Login: hfxbse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did find that [zipline](https://github.com/NixOS/nixpkgs/blob/cdc91104132291ec2bea3730f0533d1767a19c46/pkgs/by-name/zi/zipline/package.nix#L87), which also dependence on sharp >0.34, simply uses
```sh
pnpm install --force --offline --frozen-lockfile
```
during its build phase. This also works for Papra's build phase but than the install phase fails with
```
papra> [ERR_PNPM_DEPLOY_NONINJECTED_WORKSPACE] By default, starting from pnpm v10, we only deploy from workspaces that have "inject-workspace-packages=true" set
papra> 
papra> If you want to deploy without using injected dependencies, run "pnpm deploy" with the "--legacy" flag or set "force-legacy-deploy" to true
```
I tried setting [`inject-workspace-packages`](https://pnpm.io/workspaces#injectworkspacepackages) to `true` but this breaks the build phase again
```
papra> Running phase: buildPhase
papra> [WARN] using --force I sure hope you know what you are doing
papra> Scope: all 13 workspace projects
papra> [ERR_PNPM_LOCKFILE_CONFIG_MISMATCH] Cannot proceed with the frozen installation. The current "settings.injectWorkspacePackages" configuration doesn't match the value found in the lockfile
papra> 
papra> Update your lockfile using "pnpm install --no-frozen-lockfile"
```
Adding `--legacy --offline` to `pnpm deploy` seems [the most promising](https://github.com/hfxbse/nixpkgs/blob/6f959bdfe794fab6038cbacafd0db61854568c47/pkgs/by-name/pa/papra/package.nix) so far but the install phase fails currently with
```
papra> Running phase: installPhase
papra> [WARN] Shared workspace lockfile detected but configuration forces legacy deploy implementation.
papra> .                                        | [WARN] A pnpm-lock.yaml file exists. The current configuration prohibits to read or write a lockfile
papra> Packages are cloned from the content-addressable store to the virtual store.
papra>   Content-addressable store is at: /build/tmp.EhVycDchmi/v11
papra>   Virtual store is at:             ../../nix/store/fnsp111fiqyhbj466bqaa7qwfpcw3vrb-papra-26.5.0/lib/node_modules/.pnpm
papra> Progress: resolved 1, reused 0, downloaded 0, added 0
papra> /build/source/apps/papra-server:
papra> [ERR_PNPM_NO_OFFLINE_META] Failed to resolve @aws-sdk/lib-storage@>=3.835.0 <4.0.0-0 in package mirror /build/.home/.cache/pnpm/v11/metadata/registry.npmjs.org/@aws-sdk/lib-storage.jsonl
papra> 
papra> This error happened while installing a direct dependency of /build/source/apps/papra-server
```
Or maybe copy from zipline again and replace `pnpm deploy` with [custom logic](https://github.com/NixOS/nixpkgs/blob/cdc91104132291ec2bea3730f0533d1767a19c46/pkgs/by-name/zi/zipline/package.nix#L95)?
