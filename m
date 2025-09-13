From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Drop POWER ELF ABI auto-detect patch
Date: Sat, 13 Sep 2025 14:21:30 +0000
Message-ID: <442608.c3288450771@nixpkgs.nixlore.dev>
In-Reply-To: <442608@nixpkgs.nixlore.dev>
References: <442608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442608#issuecomment-3288450771
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't even get to systemd, `libcap` fails before it

```
/nix/store/gp3h46w93a424jvnp78niym40sp5j6j5-go-1.25.0/share/go/pkg/tool/linux_amd64/link: external linking not supported for linux/ppc64
make[1]: *** [Makefile:67: web] Error 1
```

https://github.com/NixOS/nixpkgs/blob/ab0f3607a6c7486ea22229b92ed2d355f1482ee0/pkgs/by-name/li/libcap/package.nix#L12

This check returns true under cross, but building natively this would be false… I think `go` on powerpc64 is kinda unsalvageable (same conclusion that Debian has come to), so I have no real interest in figuring out what's going wrong there…

*(Edit: CGO for ppc64/linux is known-borked/incomplete, disabling it fixes `libcap` powerpc64 cross. Guess I'll submit that…)*

Try cross for powerpc64le-linux / the `powernv` example. It's still POWER, and the toolchain for that should be available in the cache. Building `libcap` and `systemdMinimal` works with that target for me.
