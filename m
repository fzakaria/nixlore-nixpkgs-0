From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: 3.6.0 -> 3.6.1
Date: Tue, 10 Feb 2026 08:18:03 +0000
Message-ID: <484463.c3876061772@nixpkgs.nixlore.dev>
In-Reply-To: <484463@nixpkgs.nixlore.dev>
References: <484463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484463#issuecomment-3876061772
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke cross-compiling to Windows.

```bash
$ nix-build -A pkgs.pkgsCross.mingwW64.openssl
this derivation will be built:
  /nix/store/h9lschw8hlipi9ljypnng5f92gd8zcsk-openssl-x86_64-w64-mingw32-3.6.1.drv
building '/nix/store/h9lschw8hlipi9ljypnng5f92gd8zcsk-openssl-x86_64-w64-mingw32-3.6.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/nl95ql07rlggvh6hy92ws4jh3fl3xlac-openssl-3.6.1.tar.gz
source root is openssl-3.6.1
setting SOURCE_DATE_EPOCH to timestamp 1769520834 of file "openssl-3.6.1/util/write-man-symlinks"
Running phase: patchPhase
applying patch /nix/store/sq4h6bqjx12v9whvm65pjss25hg1538q-nix-ssl-cert-file.patch
patching file crypto/x509/by_file.c
Hunk #1 succeeded at 53 with fuzz 1 (offset -1 lines).
applying patch /nix/store/cklrwbwi889pp2fdsswdjvn12sdy5i5j-openssl-disable-kernel-detection.patch
patching file Configure
Hunk #1 succeeded at 1856 with fuzz 1 (offset 142 lines).
applying patch /nix/store/i58agvhx8bmdjlspgkk4m3ylh5348iim-use-etc-ssl-certs.patch
patching file include/internal/common.h
Hunk #1 succeeded at 82 (offset -1 lines).
applying patch /nix/store/xczrbfyj389563yl4p13awjcjc0ljwdi-fix-mingw-linking.patch
patching file test/bioprinttest.c
Hunk #1 FAILED at 541.
1 out of 1 hunk FAILED -- saving rejects to file test/bioprinttest.c.rej
error: Cannot build '/nix/store/h9lschw8hlipi9ljypnng5f92gd8zcsk-openssl-x86_64-w64-mingw32-3.6.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/24n89iak402378nn5b4lpqmj4yryipxp-openssl-x86_64-w64-mingw32-3.6.1-bin
         /nix/store/jhn51z29qdb0c073fz0x1p4h1519h4ql-openssl-x86_64-w64-mingw32-3.6.1-doc
         /nix/store/m20rwvl3mpvaf25aaycm6b91p55xamms-openssl-x86_64-w64-mingw32-3.6.1
         /nix/store/warq9rqp1gxrpyri3jq9hzgj60vdb4ys-openssl-x86_64-w64-mingw32-3.6.1-dev
         /nix/store/zi4vhcmm74nia0zpzg2386i3hpvhnqwn-openssl-x86_64-w64-mingw32-3.6.1-man
       Last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/nl95ql07rlggvh6hy92ws4jh3fl3xlac-openssl-3.6.1.tar.gz
       > source root is openssl-3.6.1
       > setting SOURCE_DATE_EPOCH to timestamp 1769520834 of file "openssl-3.6.1/util/write-man-symlinks"
       > Running phase: patchPhase
       > applying patch /nix/store/sq4h6bqjx12v9whvm65pjss25hg1538q-nix-ssl-cert-file.patch
       > patching file crypto/x509/by_file.c
       > Hunk #1 succeeded at 53 with fuzz 1 (offset -1 lines).
       > applying patch /nix/store/cklrwbwi889pp2fdsswdjvn12sdy5i5j-openssl-disable-kernel-detection.patch
       > patching file Configure
       > Hunk #1 succeeded at 1856 with fuzz 1 (offset 142 lines).
       > applying patch /nix/store/i58agvhx8bmdjlspgkk4m3ylh5348iim-use-etc-ssl-certs.patch
       > patching file include/internal/common.h
       > Hunk #1 succeeded at 82 (offset -1 lines).
       > applying patch /nix/store/xczrbfyj389563yl4p13awjcjc0ljwdi-fix-mingw-linking.patch
       > patching file test/bioprinttest.c
       > Hunk #1 FAILED at 541.
       > 1 out of 1 hunk FAILED -- saving rejects to file test/bioprinttest.c.rej
       For full logs, run:
         nix log /nix/store/h9lschw8hlipi9ljypnng5f92gd8zcsk-openssl-x86_64-w64-mingw32-3.6.1.drv
```
