From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nrfutil: 7.13.0 -> 8.1.1, package all installables
Date: Mon, 08 Sep 2025 05:35:56 +0000
Message-ID: <440671.c3264680378@nixpkgs.nixlore.dev>
In-Reply-To: <440671@nixpkgs.nixlore.dev>
References: <440671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440671#issuecomment-3264680378
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the patch @h7x4 ! Yes it fixes the Segger JLink issue as can be seen in the strace log.

However, there's still another issue as there is another executable that needs to be placed under the nix store.

```
ldd ~/.nrfutil/lib/nrfutil-device/plugin-probe-worker linux-vdso.so.1 (0x00007f46e9803000) libudev.so.1 => not found libgcc_s.so.1 => /nix/store/n9mggs3wskqv3vqd4xn8hbq2yzcf2z1d-xgcc-14.3.0-libgcc/lib/libgcc_s.so.1 (0x00007f46e97cf000) libc.so.6 => /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6 (0x00007f46e8400000) /lib64/ld-linux-x86-64.so.2 => /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f46e9805000)
```

[nrfutil-device.txt](https://github.com/user-attachments/files/22201782/nrfutil-device.txt)
