From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 08 Sep 2026 22:50:05 +0000
Message-ID: <557896.rc3962964915@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.424cefcdb592@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.424cefcdb592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3962964915
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/wrapper/wrapper.sh b/pkgs/development/compilers/swift/wrapper/wrapper.sh
> @@ -1,313 +0,0 @@
> [...]
> -    case "${extraBefore[i]}" in
> -    -target)
> -        i=$((i + 1))
> -        # On Darwin only, need to change 'aarch64' to 'arm64'.
> -        extraBefore[i]="${extraBefore[i]/aarch64-apple-/arm64-apple-}"
> -        # On Darwin, Swift requires the triple to be annotated with a version.
> -        # TODO: Assumes macOS.
> -        extraBefore[i]="${extraBefore[i]/-apple-darwin/-apple-macosx${MACOSX_DEPLOYMENT_TARGET:-11.0}}"

This target version handling seems to have gotten lost in translation.

```nix
let
  pkgs = import /Users/ihrachyshka/src/nixpkgs/swift { };
in
pkgs.runCommand "swift-deployment-target-repro"
  {
    nativeBuildInputs = [
      pkgs.swiftPackages.swift
      pkgs.darwin.cctools
    ];
  }
  ''
    printf '%s\n' 'print("hello")' > main.swift

    swiftc -c main.swift -o main.o

    otool -l main.o | sed -n '/LC_BUILD_VERSION/,+8p'

    actual=$(
      otool -l main.o \
        | sed -n 's/^[[:space:]]*minos[[:space:]]*//p' \
        | head -1
    )

    echo "expected minos: $MACOSX_DEPLOYMENT_TARGET"
    echo "actual minos:   $actual"

    test "$actual" = "$MACOSX_DEPLOYMENT_TARGET"
    touch "$out"
  ''
```

```
>  nix-build /tmp/swift-deployment-target-repro.nix
building '/nix/store/jp7rmx3qh274bl6cpg1b0w76pplbcnl8-swift-deployment-target-repro.drv'...
      cmd LC_BUILD_VERSION
  cmdsize 24
 platform 1
    minos 27.0
      sdk 26.5
   ntools 0
Load command 2
     cmd LC_SYMTAB
 cmdsize 24
expected minos: 14.0
actual minos:   27.0
error: build of '/nix/store/jp7rmx3qh274bl6cpg1b0w76pplbcnl8-swift-deployment-target-repro.drv' on 'ssh-ng://ihrachyshka@mmini' failed: Cannot build '/nix/store/jp7rmx3qh274bl6cpg1b0w76pplbcnl8-swift-deployment-target-repro.drv'.
       Reason: builder failed with exit code 1.
```
