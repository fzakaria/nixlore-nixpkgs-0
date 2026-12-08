From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Tue, 08 Dec 2026 14:01:23 +0000
Message-ID: <569968.c7519343684@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-7519343684
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A data point for the pnpm 12 target version: T3 Code v0.1.15 (pingdotgg/t3code) pins `pnpm@12.26.0`. pnpm 12.9.0 cannot install its lockfile with `--frozen-lockfile`. The `undici` dependency is a catalog entry that a `pnpm.overrides` entry (`"undici@^8": "catalog:"`) also covers:

```
- undici (lockfile: 8.12.4, manifest: catalog:)
```

When I change the lockfile specifier to `'catalog:'`, 12.9.0 still rejects it, with the two sides swapped (`lockfile: catalog:, manifest: 8.12.4`). So the only fix is a newer pnpm.

For now we build T3 Code with `pnpm_12.override { version = "12.26.0"; … cargoPatches = [ ]; }` and add `zstd` to `buildInputs`, the same as this PR does (https://github.com/OSSystems/t3code-nix/pull/31). `fetchPnpmDeps` with `fetcherVersion = 4` works for it. 12.26.0 already contains the webpki bump, so `12-bump-webpki.patch` is not needed.

I did not test 12.22.0, so I cannot say if it is sufficient. Can this PR target 12.26.0 or later (12.28.0 is current)?
