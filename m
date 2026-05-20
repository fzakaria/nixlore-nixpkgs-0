From: "skoblenick" <skoblenick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bruno / bruno-cli: unnecessary dev packages pulled
Date: Wed, 20 May 2026 20:57:53 +0000
Message-ID: <514862.c4502577774@nixpkgs.nixlore.dev>
In-Reply-To: <514862@nixpkgs.nixlore.dev>
References: <514862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514862#issuecomment-4502577774
X-GitHub-Login: skoblenick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding data from the `bruno-cli` side specifically:

```
$ nix path-info --closure-size -S nixpkgs#bruno-cli
/nix/store/4wahixiks4wn8r84spxwj3hkb1clbkx5-bruno-cli-3.3.0      3291259128
```

**3.3 GB closure** (~700 MB compressed download) for a CLI tool that runs API collections from the command line.

The upstream project explicitly separates the [CLI (`packages/bruno-cli`)](https://github.com/usebruno/bruno/tree/main/packages/bruno-cli) from the [desktop app (`packages/bruno-electron`)](https://github.com/usebruno/bruno/tree/main/packages/bruno-electron). The CLI is published as `@usebruno/cli` on npm and installs at ~51 MB via `npm install` — no Electron, no Chromium, no canvas, no native GUI dependencies.

The Nix derivation for `bruno-cli` should be a separate, minimal build that only packages `@usebruno/cli` with a Node.js runtime, rather than sharing the dependency closure with the full desktop app.

### System info

```
 - system: "aarch64-darwin"
 - host os: Darwin 25.5.0, macOS 26.5
 - multi-user?: yes
 - sandbox: no
 - version: nix-env (Determinate Nix 3.15.2) 2.33.1
```
