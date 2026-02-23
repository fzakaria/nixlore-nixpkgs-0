From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: splices do not compose correctly
Date: Mon, 23 Feb 2026 23:06:49 +0000
Message-ID: <476822.c3947841297@nixpkgs.nixlore.dev>
In-Reply-To: <476822@nixpkgs.nixlore.dev>
References: <476822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476822#issuecomment-3947841297
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I... think the thing I'm running into right now is a concrete example of this? When I build pkgsCross.x86_64-freebsd.buildPackages.python3Packages.bcrypt, it pulls in python3 for the freebsd target as the host python while trying to build bcrypt which of course fails.

```shell
$ nix-shell -A pkgsCross.x86_64-freebsd.buildPackages.python3Packages.bcrypt

[nix-shell:~/proj/nix/nixpkgs]$ rm -rf build-dir && mkdir build-dir && cd build-dir && export NIX_BUILD_TOP="$PWD" && for f in $outputs; do eval "export $f=$PWD/$f"; done                              

[nix-shell:~/proj/nix/nixpkgs/build-dir]$ unpackPhase
[omitted]

[nix-shell:~/proj/nix/nixpkgs/build-dir]$ cd source/

[nix-shell:~/proj/nix/nixpkgs/build-dir/source]$ patchPhase 
[omitted]

[nix-shell:~/proj/nix/nixpkgs/build-dir/source]$ configurePhase 
no configure script, doing nothing

[nix-shell:~/proj/nix/nixpkgs/build-dir/source]$ echo $CARGO_BUILD_TARGET
x86_64-unknown-linux-gnu

[nix-shell:~/proj/nix/nixpkgs/build-dir/source]$ echo $PYO3_CROSS_LIB_DIR
/nix/store/jbaqijqk62nnvi6sr8nan5q1c1lwndgj-python3-x86_64-unknown-freebsd-3.13.11/lib/python3.13

[nix-shell:~/proj/nix/nixpkgs/build-dir/source]$ 
```

setuptools-rust, whose hook sets these variables, is added as a `build-system` dependency so it is put into `nativeBuildInputs`. Since bcrypt is being built at the level of linux-linux-freebsd (build-host-target), its nativeBuildInputs should be built at linux-linux-linux, but it pulls in freebsd anyway.
