From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] minimal-bootstrap: Package updates
Date: Wed, 12 Aug 2026 20:51:55 +0000
Message-ID: <547879.c5272660247@nixpkgs.nixlore.dev>
In-Reply-To: <547879@nixpkgs.nixlore.dev>
References: <547879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547879#issuecomment-5272660247
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When bootstrap `glibc` is newer than main one this breaks build of `perl` on systems where `perl` is a deep dependency of `stdenv`:

```
I used the command:

        cc -o try -O2 -D_REENTRANT -D_GNU_SOURCE -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/nix/store/igdvyp1m87r8kpji7db9ifx5khldm5ql-glibc-2.42-67-dev/include -fstack-protector-strong -L/nix/store/zrwq5blyc5zgyydhyf336bqas0nyjp6c-glibc-2.42-67/lib try.c -lpthread -ldl -lm -lcrypt -lutil -lc
         ./try

and I got the following output:

/nix/store/cy6rg9xrz6j4k8icf9zmyr7n8yzpwwdi-binutils-patchelfed-ld-2.46.1/bin/ld.bfd: /nix/store/rj73qppbcgq7ad1fp0wmg0jcqq4hfdmm-libxcrypt-4.5.2/lib/libcrypt.so: undefined reference to `__memset_explicit_chk@GLIBC_2.43'
collect2: error: ld returned 1 exit status
I can't compile the test program.
```

Note now early `libxcrypt` is built against bootstrap `glibc-2.44`, but it fails to run against `glibc-2.42` due to missing recently added `__memset_explicit_chk`.

I would say that bootstrap packages should never be newer than main packages.
