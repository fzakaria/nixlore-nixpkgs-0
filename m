From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qui: update pnpmDeps' fetcherVersion from 3 to 4
Date: Fri, 29 May 2026 15:23:48 +0000
Message-ID: <524812.c4576903592@nixpkgs.nixlore.dev>
In-Reply-To: <524812@nixpkgs.nixlore.dev>
References: <524812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524812#issuecomment-4576903592
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That nixpkgs-review result is rather confusing. I was expecting the new fetcher to fix the build issues, but apparently there is another Darwin-related fetcher bug in play here?

The final error from the log is:

```console
2026-05-29T09:59:09.4366700Z qui-web-pnpm-deps> /nix/store/0y3vzjqz42dmyasywgr6ipcfb0nwdzvy-stdenv-darwin/setup: line 1831:  7511 Killed: 9                  pnpm install --force --ignore-scripts --registry="$NIX_NPM_REGISTRY" --frozen-lockfile
```

The OS sent a SIGKILL, I assume because it ran out of memory. Before that it spams the log with:

```console
qui-web-pnpm-deps> (node:7511) Warning: File descriptor 46 opened in unmanaged mode twice
qui-web-pnpm-deps> (node:7511) Warning: File descriptor 46 closed but not opened in unmanaged mode
qui-web-pnpm-deps> (node:7511) Warning: File descriptor 46 opened in unmanaged mode twice
qui-web-pnpm-deps> (node:7511) Warning: File descriptor 46 closed but not opened in unmanaged mode
```

There are most likely problems with pnpm on darwin in general. I've noticed the same issues here: https://github.com/NixOS/nixpkgs/pull/522703#issuecomment-4523482979, and the darwin build passed when SSH-ing into the GHA hosted darwin runner and running a `nix build` there.
