From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qui: update pnpmDeps' fetcherVersion from 3 to 4
Date: Wed, 10 Jun 2026 22:59:47 +0000
Message-ID: <524812.c4675480091@nixpkgs.nixlore.dev>
In-Reply-To: <524812@nixpkgs.nixlore.dev>
References: <524812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524812#issuecomment-4675480091
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a darwin builder I checked the result of `qui` on this PR and a commit prior, both fail with the same message, unrelated to this PR:
```console
> /nix/store/0y3vzjqz42dmyasywgr6ipcfb0nwdzvy-stdenv-darwin/setup: line 1827: 97369 Abort trap: 6
pnpm install --force --ignore-scripts --registry="$NIX_NPM_REGISTRY" --frozen-lockfile
```
It builds on Hydra (https://hydra.nixos.org/build/331391260), trying to reproduce it on the same builder results in a slightly different error:
```console
> /nix/store/0y3vzjqz42dmyasywgr6ipcfb0nwdzvy-stdenv-darwin/setup: line 1826: 16774 Killed: 9
pnpm install --force --ignore-scripts --registry="$NIX_NPM_REGISTRY" --frozen-lockfile
```

In the above issue there's a PR mentioned that should fix similar nodejs packages on darwin.
