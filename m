From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glycin: make /usr optional
Date: Wed, 31 Dec 2025 00:03:11 +0000
Message-ID: <469403.c3700886909@nixpkgs.nixlore.dev>
In-Reply-To: <469403@nixpkgs.nixlore.dev>
References: <469403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469403#issuecomment-3700886909
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an update: there is a legitimate (?) use of `/usr/bin/env` which is used in many nixpkgs update scripts including maintainer scripts. (see `man 1 nix-shell`)

Example: 
```bash
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p coreutils nix nix-update curl jq
# shellcheck shell=bash
```

But this does seem like a compatibility scheme we can go without as one can just invoke the bash script via `nix-shell --run`
