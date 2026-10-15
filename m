From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npins: fix forced system libraries
Date: Thu, 15 Oct 2026 22:01:23 +0000
Message-ID: <574616.r5540465527@nixpkgs.nixlore.dev>
In-Reply-To: <574616@nixpkgs.nixlore.dev>
References: <574616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574616#pullrequestreview-5540465527
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

thank

```console
$ # before
$ ldd /nix/store/h4isfmchpfjm9xryzf6sqsw9xpg5mdal-npins-0.5.1/bin/.npins-wrapped
        linux-vdso.so.1 (0x000079d8a8258000)
        libgcc_s.so.1 => /nix/store/j7qx4s4mr17j1wqgvqdzj33lmrnzb387-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x000079d8a8222000)
        libc.so.6 => /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/libc.so.6 (0x000079d8a7400000)
        /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x000079d8a825a000)
$ # after
$ ldd /nix/store/f5ipwl6rhgrqrv1ydkkhafyzxrzmivq0-npins-0.5.1/bin/.npins-wrapped
        linux-vdso.so.1 (0x0000708a97006000)
        libcrypto.so => /nix/store/w0qlvk9cvqz73k69gfd7sy15x7zj8hcm-aws-lc-5.11.0/lib/libcrypto.so (0x0000708a96200000)
        libgcc_s.so.1 => /nix/store/j7qx4s4mr17j1wqgvqdzj33lmrnzb387-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x0000708a96fd0000)
        libc.so.6 => /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/libc.so.6 (0x0000708a95e00000)
        /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x0000708a97008000)
```

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
