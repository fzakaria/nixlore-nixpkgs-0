From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove assert on linux
Date: Mon, 21 Jul 2025 19:18:10 +0000
Message-ID: <427219.c3098062743@nixpkgs.nixlore.dev>
In-Reply-To: <427219@nixpkgs.nixlore.dev>
References: <427219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427219#issuecomment-3098062743
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hopefully this has zero rebuilds, let's see...

A bunch of rebuilds on the first try. Added one missing `meta.platforms = linux` for `ply`. The remaining "new" packages are `linuxPackages...stdenv` - which seems to be just an alias to `stdenv`. Looks a bit odd, but shouldn't be a problem:

```
% nix-build --argstr system aarch64-darwin -A linuxKernel.packages.linux_5_10.stdenv
/nix/store/8ncahfy2083zkv8rgmzzndpdqj3yxq2a-stdenv-darwin
```
