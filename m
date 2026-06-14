From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 2.18.3 -> 2.21.0
Date: Sun, 14 Jun 2026 07:56:24 +0000
Message-ID: <531250.c4701111787@nixpkgs.nixlore.dev>
In-Reply-To: <531250@nixpkgs.nixlore.dev>
References: <531250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531250#issuecomment-4701111787
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok i had a look at this pr and im not sure what the goal is here :confused: 

> Had to add CMake as a dependency to get it to build, otherwise nix-build pretends to build and then prints a derivation path without actually having built Cppcheck.

I can not reproduce this, i rebuild from master with `nix-build -A cppcheck --check` and got a working cppcheck binary.

```
ls -la /nix/store/c0g0fw3wrbfs3baglncbmwxqivyz305i-cppcheck-2.21.0/
total 0
dr-xr-xr-x. 1 root root        16 Jan  1  1970 .
drwxrwxr-t. 1 root nixbld 6254618 Jun 14 09:34 ..
dr-xr-xr-x. 1 root root        54 Jan  1  1970 bin
dr-xr-xr-x. 1 root root        16 Jan  1  1970 share
```

> It seems that MATCHCOMPILER is not actually used by Cppcheck's build system

I haven't looked to much into this but it is still documented upstream see here -> https://github.com/cppcheck-opensource/cppcheck#gnu-make but i guess your main issue is when converting to cmake this flag becomes `-DUSE_MATCHCOMPILER=ON` see the readme https://github.com/cppcheck-opensource/cppcheck#cmake

In the current state i would propose to close this pr.
