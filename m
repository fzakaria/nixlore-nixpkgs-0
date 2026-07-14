From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: 5.4.0 -> 5.4.1
Date: Tue, 14 Jul 2026 19:31:55 +0000
Message-ID: <540158.c4973167306@nixpkgs.nixlore.dev>
In-Reply-To: <540158@nixpkgs.nixlore.dev>
References: <540158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540158#issuecomment-4973167306
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect also says this commit broke `gcc16` in staging:
```
g++  -fno-PIE -c   -g -O2     -DIN_GCC    -fno-exceptions -fno-rtti -fasynchronous-unwind-tables -W -Wall -Wno-error=narrowing -Wwrite-strings -Wcast-qual -Wmissing-format-attribute -Wconditionally-supported -Woverloaded-virtual -pedantic -Wno-long-long -Wno-variadic-macros -Wno-overlength-strings  -DHAVE_CONFIG_H -fno-PIE -I. -I. -I../../gcc-16.1.0/gcc -I../../gcc-16.1.0/gcc/. -I../../gcc-16.1.0/gcc/../include  -I../../gcc-16.1.0/gcc/../libcpp/include -I../../gcc-16.1.0/gcc/../libcody -I/nix/store/li6mfa29d1zb9vq5sww1cfz4hjn6jmxp-gmp-with-cxx-6.3.0-dev/include -I/nix/store/945vpvpkzm7fp3wyhc0xjrzqacnfsmw0-mpfr-4.2.2-dev/include -I/nix/store/fzf36mv5sl37wn9l4a087p1qkb85xaj2-libmpc-1.4.1/include  -I../../gcc-16.1.0/gcc/../libdecnumber -I../../gcc-16.1.0/gcc/../libdecnumber/bid -I../libdecnumber -I../../gcc-16.1.0/gcc/../libbacktrace -I/nix/store/987194rdcg29fy9xd4f63cydcb0bcdsy-isl-0.20/include  -o vec.o -MT vec.o -MMD -MP -MF ./.deps/vec.TPo ../../gcc-16.1.0/gcc/vec.cc
options.cc:27216:2: error: #error 0Wabsolute-value does not have a Var() flag
27216 | #error 0Wabsolute-value does not have a Var() flag
      |  ^~~~~
options.cc:27292:2: error: #error 0Wexpansion-to-defined does not have a Var() flag
27292 | #error 0Wexpansion-to-defined does not have a Var() flag
      |  ^~~~~
options.cc:27296:2: error: #error 0Wmaybe-uninitialized does not have a Var() flag
27296 | #error 0Wmaybe-uninitialized does not have a Var() flag
      |  ^~~~~
options.cc:27300:2: error: #error 0Wshadow-ivar does not have a Var() flag
27300 | #error 0Wshadow-ivar does not have a Var() flag
      |  ^~~~~
...
```
and many more errors of the same shape. Full logs: [gcc-16.1.0.log](https://github.com/user-attachments/files/30021853/gcc-16.1.0.log)

There's some relevant discussion on bug-gawk: https://lists.gnu.org/archive/html/bug-gawk/2026-07/msg00013.html
