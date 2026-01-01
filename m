From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix GOFLAGS for structuredAttrs
Date: Thu, 01 Jan 2026 18:41:42 +0000
Message-ID: <470709.c3703986659@nixpkgs.nixlore.dev>
In-Reply-To: <470709@nixpkgs.nixlore.dev>
References: <470709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470709#issuecomment-3703986659
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like moving `GOFLAGS` into `env` unintentionally made it leak into `goModules` too (which I assume is the problem):
```bash
# now on master:
nix eval --impure --json --expr 'with import ./. {}; go-away.GOFLAGS'
"-mod=vendor -trimpath"

nix eval --impure --json --expr 'with import ./. {}; go-away.goModules.GOFLAGS'
"-mod=vendor -trimpath"

# with reverted PR:
nix eval --impure --json --expr 'with import ./. {}; go-away.GOFLAGS'
["-mod=vendor","-trimpath"]

nix eval --impure --json --expr 'with import ./. {}; go-away.goModules.GOFLAGS'
error:
...
       error: attribute 'GOFLAGS' missing
```
