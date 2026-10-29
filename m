From: "tutkodev" <tutkodev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aggregateModules: Fix no-module case
Date: Thu, 29 Oct 2026 20:05:54 +0000
Message-ID: <579390.c6507099425@nixpkgs.nixlore.dev>
In-Reply-To: <579390@nixpkgs.nixlore.dev>
References: <579390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579390#issuecomment-6507099425
X-GitHub-Login: tutkodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux (nixos-unstable 3ec63636) with a real Linux 7.3 kernel built with `CONFIG_MODULES=n`:

| | Before | With this PR |
|---|---|---|
| `aggregateModules [ kernel ]` | `depmod: ERROR: Bad version passed .` | builds ("No modules found…") |
| NixOS VM on that kernel | fails to build | builds and boots, no failed units |
| 6.18.58 modules, alone and with v4l2loopback | builds | builds, identical output |

Tests run with Claude Code; I reviewed the results.
