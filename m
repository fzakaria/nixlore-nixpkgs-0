From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix cross
Date: Thu, 31 Jul 2025 09:52:48 +0000
Message-ID: <429588.c3139278952@nixpkgs.nixlore.dev>
In-Reply-To: <429588@nixpkgs.nixlore.dev>
References: <429588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429588#issuecomment-3139278952
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think something is broken-

```
❯ nix build github:alyssais/nixpkgs/linux-cross#legacyPackages.x86_64-linux.pkgsCross.gnu64.linuxPackages_latest.kernel
error: builder for '/nix/store/nxyhlfp1r7rm0m16ykwrbd1b8sdpp0pj-linux-config-6.16.drv' failed with exit code 255;
       last 25 log lines:
       > GOT: * Runtime Testing
       > GOT: *
       > QUESTION: Runtime Testing, NAME: RUNTIME_TESTING_MENU, ALTS: N/y/?, ANSWER: n
       > GOT: n
       > QUESTION: Memtest, NAME: MEMTEST, ALTS: Y/n/?, ANSWER: y
       > GOT: y
       > QUESTION: Microsoft Hyper-V driver testing, NAME: HYPERV_TESTING, ALTS: N/y/?, ANSWER:
       > GOT:
       > GOT: *
       > GOT: * Rust hacking
       > GOT: *
       > GOT: #
       > GOT: # configuration written to .config
       > GOT: #
       > GOT: make[1]: Leaving directory '/build/linux-6.16/build'
       > GOT: make: Leaving directory '/build/linux-6.16'
       > warning: unused option: CRC32_SELFTEST
       > warning: unused option: CRYPTO_TEST
       > error: unused option: DRM_PANIC_SCREEN_QR_CODE
       > warning: unused option: POWER_RESET_GPIO
       > warning: unused option: POWER_RESET_GPIO_RESTART
       > warning: unused option: REISERFS_FS_POSIX_ACL
       > warning: unused option: REISERFS_FS_SECURITY
       > warning: unused option: REISERFS_FS_XATTR
       > error: unused option: RUST
       For full logs, run:
         nix log /nix/store/nxyhlfp1r7rm0m16ykwrbd1b8sdpp0pj-linux-config-6.16.drv
error: 1 dependencies of derivation '/nix/store/j3n421r34v43g4bjj0psjl4hm155xvlb-linux-6.16.drv' failed to build
```
it used to work
```
❯ nix build github:nixos/nixpkgs/nixos-unstable-small#legacyPackages.x86_64-linux.pkgsCross.gnu64.linuxPackages_latest.kernel --print-out-paths
/nix/store/7bh7fkf277bm75s34r12v8jarsandhzr-linux-6.16
```
