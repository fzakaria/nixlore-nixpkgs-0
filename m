From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc15: 15.2.0 -> 15.3.0
Date: Thu, 25 Jun 2026 19:22:14 +0000
Message-ID: <532074.c4803397889@nixpkgs.nixlore.dev>
In-Reply-To: <532074@nixpkgs.nixlore.dev>
References: <532074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532074#issuecomment-4803397889
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi! this pr seems to have broken `stdenvNoCC` on aarch64-linux (but x86_64-linux is fine). when running `nix-build -A stdenvNoCC --system aarch64-linux` on eb7592ed1249e8eff356914e9dc0a2bf10d8bd7e, we get the following:
```
$ nix-build -A stdenvNoCC --system aarch64-linux
warning: Ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user
this derivation will be built:
  /nix/store/43wdk13l9sb761v7c2bx3l47m1wnmp65-stdenv-linux-no-cc.drv
building '/nix/store/43wdk13l9sb761v7c2bx3l47m1wnmp65-stdenv-linux-no-cc.drv' on 'ssh-ng://builder@sunset'...
copying 0 paths...
building '/nix/store/43wdk13l9sb761v7c2bx3l47m1wnmp65-stdenv-linux-no-cc.drv'...
error: build of '/nix/store/43wdk13l9sb761v7c2bx3l47m1wnmp65-stdenv-linux-no-cc.drv' on 'ssh-ng://builder@sunset' failed: output '/nix/store/057dp7l3976rlnj4rfskssn0s2jfh5d1-stdenv-linux-no-cc' is not allowed to refer to the following paths:
       /nix/store/1bdzriipn18184zpwh2lfdabk2gqcgxn-glibc-2.42-61
       /nix/store/f04zlspmsqzyv15kcxbn6mx4wb71a0jm-libidn2-2.3.8
       /nix/store/hihrq5y6ls54k8p3r7d1xal0np2k8a54-libtool-2.5.4-lib
       /nix/store/xag03kgklavhhq66qnac59pqxpxvjqga-libunistring-1.4.2
       /nix/store/xzs7w65n77a94hmpwkfsnwqkj2k5akn4-xgcc-15.2.0-libgcc

       Shown below are chains that lead to the forbidden path(s).
       /nix/store/057dp7l3976rlnj4rfskssn0s2jfh5d1-stdenv-linux-no-cc
       ├───/nix/store/9rc2031hx6vx2x9z0dr78rn7rfc18b77-patchelf-0.15.2
       │   └───/nix/store/45i5kih6a8y520yvif1mr9qnplpdxrmh-gcc-15.3.0-lib
       │       ├───/nix/store/1bdzriipn18184zpwh2lfdabk2gqcgxn-glibc-2.42-61
       │       └───/nix/store/hihrq5y6ls54k8p3r7d1xal0np2k8a54-libtool-2.5.4-lib
       │           └───/nix/store/1bdzriipn18184zpwh2lfdabk2gqcgxn-glibc-2.42-61
       ├───/nix/store/v7345mzhjjg8nhsf20f1rkqdg114h6hd-coreutils-9.11
       │   └───/nix/store/kyhbxy5x589smbzln356yg5hv5linqkp-gmp-with-cxx-6.3.0
       │       └───/nix/store/45i5kih6a8y520yvif1mr9qnplpdxrmh-gcc-15.3.0-lib
       ├───/nix/store/n3l3nyzs50xxvbb0shikdj9hbpawiwy4-findutils-4.10.0
       │   └───/nix/store/v7345mzhjjg8nhsf20f1rkqdg114h6hd-coreutils-9.11
       └───/nix/store/ncjpsgkk33fd4npin8l8ym51k5j7rfpa-diffutils-3.12
           └───/nix/store/v7345mzhjjg8nhsf20f1rkqdg114h6hd-coreutils-9.11
       /nix/store/057dp7l3976rlnj4rfskssn0s2jfh5d1-stdenv-linux-no-cc
       ├───/nix/store/9rc2031hx6vx2x9z0dr78rn7rfc18b77-patchelf-0.15.2
       │   └───/nix/store/45i5kih6a8y520yvif1mr9qnplpdxrmh-gcc-15.3.0-lib
       │       ├───/nix/store/1bdzriipn18184zpwh2lfdabk2gqcgxn-glibc-2.42-61
       │       │   └───/nix/store/f04zlspmsqzyv15kcxbn6mx4wb71a0jm-libidn2-2.3.8
       │       └───/nix/store/hihrq5y6ls54k8p3r7d1xal0np2k8a54-libtool-2.5.4-lib
       │           └───/nix/store/1bdzriipn18184zpwh2lfdabk2gqcgxn-glibc-2.42-61
       ├───/nix/store/v7345mzhjjg8nhsf20f1rkqdg114h6hd-coreutils-9.11
       │   └───/nix/store/kyhbxy5x589smbzln356yg5hv5linqkp-gmp-with-cxx-6.3.0
       │       └───/nix/store/45i5kih6a8y520yvif1mr9qnplpdxrmh-gcc-15.3.0-lib
       ├───/nix/store/n3l3nyzs50xxvbb0shikdj9hbpawiwy4-findutils-4.10.0
       │   └───/nix/store/v7345mzhjjg8nhsf20f1rkqdg114h6hd-coreutils-9.11
       └───/nix/store/ncjpsgkk33fd4npin8l8ym51k5j7rfpa-diffutils-3.12
           └───/nix/store/v7345mzhjjg8nhsf20f1rkqdg114h6hd-coreutils-9.11
       /nix/store/057dp7l3976rlnj4rfskssn0s2jfh5d1-stdenv-linux-no-cc
       ├───/nix/store/9rc2031hx6vx2x9z0dr78rn7rfc18b77-patchelf-0.15.2
       │   └───/nix/store/45i5kih6a8y520yvif1mr9qnplpdxrmh-gcc-15.3.0-lib
       │       └───/nix/store/hihrq5y6ls54k8p3r7d1xal0np2k8a54-libtool-2.5.4-lib
       ├───/nix/store/v7345mzhjjg8nhsf20f1rkqdg114h6hd-coreutils-9.11
       │   └───/nix/store/kyhbxy5x589smbzln356yg5hv5linqkp-gmp-with-cxx-6.3.0
       │       └───/nix/store/45i5kih6a8y520yvif1mr9qnplpdxrmh-gcc-15.3.0-lib
       ├───/nix/store/n3l3nyzs50xxvbb0shikdj9hbpawiwy4-findutils-4.10.0
       │   └───/nix/store/v7345mzhjjg8nhsf20f1rkqdg114h6hd-coreutils-9.11
       └───/nix/store/ncjpsgkk33fd4npin8l8ym51k5j7rfpa-diffutils-3.12
           └───/nix/store/v7345mzhjjg8nhsf20f1rkqdg114h6hd-coreutils-9.11
       /nix/store/057dp7l3976rlnj4rfskssn0s2jfh5d1-stdenv-linux-no-cc
       ├───/nix/store/9rc2031hx6vx2x9z0dr78rn7rfc18b77-patchelf-0.15.2
       │   └───/nix/store/45i5kih6a8y520yvif1mr9qnplpdxrmh-gcc-15.3.0-lib
       │       ├───/nix/store/1bdzriipn18184zpwh2lfdabk2gqcgxn-glibc-2.42-61
       │       │   └───/nix/store/f04zlspmsqzyv15kcxbn6mx4wb71a0jm-libidn2-2.3.8
       │       │       └───/nix/store/xag03kgklavhhq66qnac59pqxpxvjqga-libunistring-1.4.2
       │       └───/nix/store/hihrq5y6ls54k8p3r7d1xal0np2k8a54-libtool-2.5.4-lib
       │           └───/nix/store/1bdzriipn18184zpwh2lfdabk2gqcgxn-glibc-2.42-61
       ├───/nix/store/v7345mzhjjg8nhsf20f1rkqdg114h6hd-coreutils-9.11
       │   └───/nix/store/kyhbxy5x589smbzln356yg5hv5linqkp-gmp-with-cxx-6.3.0
       │       └───/nix/store/45i5kih6a8y520yvif1mr9qnplpdxrmh-gcc-15.3.0-lib
       ├───/nix/store/n3l3nyzs50xxvbb0shikdj9hbpawiwy4-findutils-4.10.0
       │   └───/nix/store/v7345mzhjjg8nhsf20f1rkqdg114h6hd-coreutils-9.11
       └───/nix/store/ncjpsgkk33fd4npin8l8ym51k5j7rfpa-diffutils-3.12
           └───/nix/store/v7345mzhjjg8nhsf20f1rkqdg114h6hd-coreutils-9.11
       /nix/store/057dp7l3976rlnj4rfskssn0s2jfh5d1-stdenv-linux-no-cc
       ├───/nix/store/9rc2031hx6vx2x9z0dr78rn7rfc18b77-patchelf-0.15.2
       │   └───/nix/store/45i5kih6a8y520yvif1mr9qnplpdxrmh-gcc-15.3.0-lib
       │       ├───/nix/store/1bdzriipn18184zpwh2lfdabk2gqcgxn-glibc-2.42-61
       │       │   └───/nix/store/xzs7w65n77a94hmpwkfsnwqkj2k5akn4-xgcc-15.2.0-libgcc
       │       └───/nix/store/hihrq5y6ls54k8p3r7d1xal0np2k8a54-libtool-2.5.4-lib
       │           └───/nix/store/1bdzriipn18184zpwh2lfdabk2gqcgxn-glibc-2.42-61
       ├───/nix/store/v7345mzhjjg8nhsf20f1rkqdg114h6hd-coreutils-9.11
       │   └───/nix/store/kyhbxy5x589smbzln356yg5hv5linqkp-gmp-with-cxx-6.3.0
       │       └───/nix/store/45i5kih6a8y520yvif1mr9qnplpdxrmh-gcc-15.3.0-lib
       ├───/nix/store/n3l3nyzs50xxvbb0shikdj9hbpawiwy4-findutils-4.10.0
       │   └───/nix/store/v7345mzhjjg8nhsf20f1rkqdg114h6hd-coreutils-9.11
       └───/nix/store/ncjpsgkk33fd4npin8l8ym51k5j7rfpa-diffutils-3.12
           └───/nix/store/v7345mzhjjg8nhsf20f1rkqdg114h6hd-coreutils-9.11

error: builder for '/nix/store/43wdk13l9sb761v7c2bx3l47m1wnmp65-stdenv-linux-no-cc.drv' failed on remote builder
```

it seems to work before this pr was merged (on commit 75e94d8a89f8bdf848978603b4296cc6e7403f57). unfortunately, i don't know enough about stdenv to debug why this is the case. any chance any of y'all would know why this has broken / how to fix it?
