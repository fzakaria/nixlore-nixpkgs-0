From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: enable pie
Date: Sat, 30 Aug 2025 12:51:37 +0000
Message-ID: <437366.c3239245073@nixpkgs.nixlore.dev>
In-Reply-To: <437366@nixpkgs.nixlore.dev>
References: <437366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437366#issuecomment-3239245073
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the culprit is that the x86 bootstrap files are newer than the aarch64 bootstrap files:

```
libc.so.6: ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.38-44/lib/ld-linux-x86-64.so.2, BuildID[sha1]=9ef638952a40c9865682c95e2737ffad1a3de93e, for GNU/Linux 3.10.0, not stripped
libc.so.6: ELF 64-bit LSB shared object, ARM aarch64, version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.35-224/lib/ld-linux-aarch64.so.1, BuildID[sha1]=53bf3c657460d780e4ee4b7fca3b4c0fedd205f1, for GNU/Linux 3.10.0, not stripped
```

Do note the glibc version here.

Bundling Scrt1.o (required for PIE executables) was added in https://github.com/NixOS/nixpkgs/pull/253760/files. So I guess the bootstrap files would require an update to make this work on aarch64?

cc @lovesegfault
