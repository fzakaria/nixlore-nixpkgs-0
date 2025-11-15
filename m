From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcap: 2.76 -> 2.77, Fix cross compilation.
Date: Sat, 15 Nov 2025 13:08:05 +0000
Message-ID: <460394.c3536472076@nixpkgs.nixlore.dev>
In-Reply-To: <460394@nixpkgs.nixlore.dev>
References: <460394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460394#issuecomment-3536472076
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this cherry picked on top of `nixos-unstable`. It still fails when cross compiling `aarch64-darwin` -> `aarch64-linux`:
```
$ nix build -L -f . pkgsCross.aarch64-multiplatform.libcap
...
libcap-aarch64-unknown-linux-gnu> ld: library not found for -lresolv
libcap-aarch64-unknown-linux-gnu> clang: error: linker command failed with exit code 1 (use -v to see invocation)
```

I fixed it in #461685.
