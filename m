From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.tuxedo-drivers: build failure
Date: Wed, 21 Oct 2026 09:01:51 +0000
Message-ID: <576266.c6312164868@nixpkgs.nixlore.dev>
In-Reply-To: <576266@nixpkgs.nixlore.dev>
References: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6312164868
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tuxedo-drivers` also fails before reaching the 7.3 compile errors on nixos-unstable (02c087f), and not only for 7.3; `linuxPackages_7_2.tuxedo-drivers` (7.2.11) fails as well.

This seems to be caused by the module signing flags from #571181. The make flags now include `cmd_sign=/nix/store/...-kmodigest-0.1.0/bin/kmodigest$$(space)$$@`, and the `all` target in `tuxedo-drivers`' own Makefile passes them through the shell again (`make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) modules`), where the parenthesis breaks:

```
bash: -c: line 1: syntax error near unexpected token `('
make: *** [Makefile:29: all] Error 2
```

Calling the kernel's build directly (`make -C $KDIR M=$PWD modules`) instead of the package's `all` target would presumably avoid this. Of course, the 7.3 errors still need a newer `tuxedo-drivers` release.
