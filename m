From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/stdenv/linux: init native LLVM
Date: Sat, 29 Nov 2025 16:11:24 +0000
Message-ID: <463395.c3591778014@nixpkgs.nixlore.dev>
In-Reply-To: <463395@nixpkgs.nixlore.dev>
References: <463395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463395#issuecomment-3591778014
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got a failure of stdenv build:
```
┃   Shown below are chains that lead to the forbidden path(s).
┃        /nix/store/8l3p4almd42x1hy56f3grj61f5ksclvw-stdenv-linux
┃        └───/nix/store/0g9b834f49mdsr90mgzavamjq1ghf8wi-clang-wrapper-21.1.2
┃            └───/nix/store/xs12qs4n4pchrpgr314rcs427hlgjcgj-llvm-binutils-wrapper-21.1.2
┃                └───/nix/store/dn0cwhifbi8c0mdhbnn7r4hxz5fnq6rq-llvm-binutils-21.1.2
┃                    └───/nix/store/7jfyfjvsabllq8xvg894a5q7dx4a18by-llvm-21.1.2
┃                        └───/nix/store/b59p5j0w9bjpn8534vygslc1hl1i7hyz-libpfm-4.13.0
```

It seems the only user for `libpfm` in llvm is `llvm-exegesis`, we might want to consider turning that off for building the stdenv or disabling the disallowed requisites test on `libpfm`.
