From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup: installed/patched binaries do not run on musl host
Date: Fri, 11 Dec 2026 05:12:03 +0000
Message-ID: <600611.c7610698495@nixpkgs.nixlore.dev>
In-Reply-To: <600611@nixpkgs.nixlore.dev>
References: <600611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600611#issuecomment-7610698495
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This predates #593462. The rustup patch has always set the glibc loader as the interpreter of every binary it installs, including musl ones. #593462 only routes it through the `nix-support/ld.so` symlink, which is why that path now shows up in `ldd`. Musl binaries need `libc.so`, which glibc’s loader resolves to its own linker script, hence `invalid ELF header`. I reproduced that error both with the glibc loader set directly and through a symlink.
