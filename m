From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 26.06.9 -> 26.06.10
Date: Wed, 04 Nov 2026 21:07:12 +0000
Message-ID: <583251.c6642130563@nixpkgs.nixlore.dev>
In-Reply-To: <583251@nixpkgs.nixlore.dev>
References: <583251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583251#issuecomment-6642130563
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak I attempted to rebuild, test, and approve the PR, but came across the following:

---

The package hangs during build until 2026-11-05 00:00 UTC.

Every file in `clightning-v26.06.10.zip` has an mtime of `2026-11-05 00:00`. Before that time `Makefile` is in the future, so `make` keeps re-running `./configure --reconfigure`:

```
clightning> make: Warning: File 'Makefile' has modification time 13105 s in the future
clightning> ./configure --reconfigure
clightning> Compiling ccan/tools/configurator/configurator...done
...
```

On x86_64-linux this repeated 130 times in about 20 minutes without compiling any objects. After that time the build will probably go through, so a passing build afterwards doesn't show the problem is fixed. A backport built early would hang the same way.

Resetting the mtimes after unpacking fixes it:

```nix
  postUnpack = ''
    find "$sourceRoot" -exec touch -h -d @1 {} +
  '';
```

With that change, it builds on x86_64-linux and `lightningd --version` reports `v26.06.10`. I haven't tested darwin.

Assisted-by: Claude Code (Claude Opus 5.5)
