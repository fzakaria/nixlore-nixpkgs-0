From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Wed, 10 Sep 2025 15:46:38 +0000
Message-ID: <439314.c3275542357@nixpkgs.nixlore.dev>
In-Reply-To: <439314@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#issuecomment-3275542357
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So is the thinking that the existing instances of `hardeningDisable = [ "pie" ];` were required when we were injecting a flag, because `-no-pie` wouldn’t work, but that doing it this way makes them all work because they’re already trying to pass `-no-pie`?

Sometimes the package already passes `-no-pie`.  
Sometimes the package passes flags that are incompatible with pie such as `-mcmodel=large`. This causes a failure with `hardeningEnable = [ "pie" ];` `cc1plus: sorry, unimplemented: code model ‘large’ with ‘-fpic’`  
The `--enable-default-pie` flag doesn't enable pie if it would immediately cause an error, so does not share this failure mode.

valgrind is an example of a package that will fail at runtime if pie is enabled. It has `hardeningDisable = [ "pie" "stackprotector" ];`. valgrind's [configure script sets `-no-pie` when needed](https://sourceware.org/git/?p=valgrind.git;a=blob;f=configure.ac;h=ee623b050fdc0e7b80b8d8dba5821f5e7f79a40f;hb=HEAD#l2993), so should not break with this PR applied.

The worst case scenario for this approach is a package that passes flags that are compatible with PIE, doesn't pass `-no-pie`, but produces binaries that will fail at runtime if PIE is enabled.
