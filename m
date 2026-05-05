From: "chopsticks-user" <chopsticks-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flang: can't compile
Date: Tue, 05 May 2026 09:05:14 +0000
Message-ID: <516651.c4377883400@nixpkgs.nixlore.dev>
In-Reply-To: <516651@nixpkgs.nixlore.dev>
References: <516651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516651#issuecomment-4377883400
X-GitHub-Login: chopsticks-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Scrt1.o` `crti.o` and `crtn.o` are provided by `glibc` while `libgcc` provides `crtbeginS.o` and `crtendS.o` along with gcc libraries. `flang`'s source doesn't seem to have the two packages in `buildInputs`. A temporary solution for the time being:

```
nix shell nixpkgs#flang

alias flang-wrapped="flang -B/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib -B/nix/store/wn351sdqain3snlj8snyqwg5wlwc2d2h-libgcc-x86_64-unknown-linux-gnu-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0 -L/nix/store/wn351sdqain3snlj8snyqwg5wlwc2d2h-libgcc-x86_64-unknown-linux-gnu-15.2.0/lib"

flang-wrapped test.f95
```
