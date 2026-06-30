From: "ben-ruhlig" <ben-ruhlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agent-browser: 0.27.0 -> 0.31.1
Date: Tue, 30 Jun 2026 06:54:59 +0000
Message-ID: <536315.c4840696799@nixpkgs.nixlore.dev>
In-Reply-To: <536315@nixpkgs.nixlore.dev>
References: <536315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536315#issuecomment-4840696799
X-GitHub-Login: ben-ruhlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is a pnpm issue. I was able to reproduce the macOS failure locally and isolated it to the pnpm dependency derivation.

This fails on `aarch64-darwin`:

```bash
nix build -L ".#legacyPackages.aarch64-darwin.agent-browser.passthru.dashboard.pnpmDeps"
```

Failure:

```text
Killed: 9 pnpm install --force --ignore-scripts '--filter=dashboard' --registry="$NIX_NPM_REGISTRY" --frozen-lockfile
```

Before the SIGKILL, the log repeatedly shows the same unmanaged file descriptor warnings discussed in [#525627](https://github.com/NixOS/nixpkgs/issues/525627):

```text
Warning: File descriptor ... closed but not opened in unmanaged mode
Warning: File descriptor ... opened in unmanaged mode twice
```

I also tested `fetcherVersion = 4`, but it does not get far enough to produce a new hash; the `pnpm install` process is still killed.

I think this PR is currently blocked by the pnpm 11 / Darwin `fetchPnpmDeps` issue in [#525627](https://github.com/NixOS/nixpkgs/issues/525627).
