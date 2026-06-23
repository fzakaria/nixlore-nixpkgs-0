From: "fengmk2" <fengmk2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vite-plus: init at 1.1.0
Date: Tue, 23 Jun 2026 01:48:59 +0000
Message-ID: <533925.rc3456499755@nixpkgs.nixlore.dev>
In-Reply-To: <533925.rc3449449232@nixpkgs.nixlore.dev>
References: <533925@nixpkgs.nixlore.dev> <533925.rc3449449232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533925#discussion_r3456499755
X-GitHub-Login: fengmk2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vite-plus/npm/package-lock.json b/pkgs/by-name/vi/vite-plus/npm/package-lock.json

> Can't you build the CLI from the monorepo?

I dug into this and don't think it's feasible from the published source. The published `vite-plus` is `packages/cli`, which depends on `@voidzero-dev/vite-plus-core` (`workspace:*`) and builds it first. [`packages/core/build.ts`](https://github.com/voidzero-dev/vite-plus/blob/v0.2.1/packages/core/build.ts) builds against the full rolldown and vite source trees:

```ts
import { build } from 'rolldown';
import viteRolldownConfig from '../../vite/packages/vite/rolldown.config.js';
```

`rolldown/` and `vite/` aren't in the published source (GitHub archive or npm), they're synced in at dev/CI time by the justfile's `sync-remote`. So a source build would mean vendoring and building all of upstream rolldown and vite (plus their native napi), which isn't realistic here. It's the same reason rolldown isn't in the Rust workspace.

On the dependency tree: I tried `fetchPnpmDeps` first, but pnpm's offline install doesn't materialize the platform-specific native-binding `optionalDependencies` (oxlint/oxfmt/rolldown and the core `@voidzero-dev/vite-plus-*` binding), so `vp` crashes at startup with `Cannot find native binding`. npm lays them out correctly, so I've switched the JS layer to `fetchNpmDeps` with a committed `package-lock.json`, verified `vp` + native bindings on aarch64-darwin, x86_64-linux, and aarch64-linux.
