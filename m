From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nyxt: 3.12.0 -> 4.0.0
Date: Sat, 07 Mar 2026 10:57:46 +0000
Message-ID: <491363.c4016251565@nixpkgs.nixlore.dev>
In-Reply-To: <491363@nixpkgs.nixlore.dev>
References: <491363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491363#issuecomment-4016251565
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current state of the PR:

`nix-build -A sbclPackages.cl-electron` (updated)
```shell
shrinking RPATHs of ELF executables and libraries in /nix/store/8p395jmk22dgra8xzxhdajrjd8cjl8zn-sbcl-cl-electron-20260307-git
shrinking /nix/store/8p395jmk22dgra8xzxhdajrjd8cjl8zn-sbcl-cl-electron-20260307-git/node_modules/7zip-bin/linux/arm/7za
shrinking /nix/store/8p395jmk22dgra8xzxhdajrjd8cjl8zn-sbcl-cl-electron-20260307-git/node_modules/7zip-bin/linux/ia32/7za
shrinking /nix/store/8p395jmk22dgra8xzxhdajrjd8cjl8zn-sbcl-cl-electron-20260307-git/node_modules/7zip-bin/linux/arm64/7za
shrinking /nix/store/8p395jmk22dgra8xzxhdajrjd8cjl8zn-sbcl-cl-electron-20260307-git/node_modules/7zip-bin/linux/x64/7za
shrinking /nix/store/8p395jmk22dgra8xzxhdajrjd8cjl8zn-sbcl-cl-electron-20260307-git/node_modules/app-builder-bin/linux/loong64/app-builder
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8p395jmk22dgra8xzxhdajrjd8cjl8zn-sbcl-cl-electron-20260307-git/node_modules/app-builder-bin/linux/arm/app-builder
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8p395jmk22dgra8xzxhdajrjd8cjl8zn-sbcl-cl-electron-20260307-git/node_modules/app-builder-bin/linux/ia32/app-builder
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8p395jmk22dgra8xzxhdajrjd8cjl8zn-sbcl-cl-electron-20260307-git/node_modules/app-builder-bin/linux/arm64/app-builder
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8p395jmk22dgra8xzxhdajrjd8cjl8zn-sbcl-cl-electron-20260307-git/node_modules/app-builder-bin/linux/riscv64/app-builder
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/8p395jmk22dgra8xzxhdajrjd8cjl8zn-sbcl-cl-electron-20260307-git/node_modules/app-builder-bin/linux/x64/app-builder
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
checking for references to /build/ in /nix/store/8p395jmk22dgra8xzxhdajrjd8cjl8zn-sbcl-cl-electron-20260307-git...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
/nix/store/8p395jmk22dgra8xzxhdajrjd8cjl8zn-sbcl-cl-electron-20260307-git
```
It builds but I get:
`patchelf: cannot find section '.dynamic'. The input file is most likely statically linked`
Idk if its bad :/

---

`nix-build -A nyxt`
```shell
error: Cannot build '/nix/store/lca47a3h3cnz7rd3063ldjsi20hvqkzm-sbcl-enchant-20241012-git.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0d40l9fra09989c3i0b5ryy8s9s9fa6d-sbcl-enchant-20241012-git
       Last 25 log lines:
       > ;                                #<CFFI::FOREIGN-STRING-TYPE :UTF-8>)
       > ;
       > ; note: doing SAP to pointer coercion (cost 20)
       >
       > ; ==>
       > ;   (CFFI:TRANSLATE-FROM-FOREIGN ENCHANT::DESC
       > ;                                #<CFFI::FOREIGN-STRING-TYPE :UTF-8>)
       > ;
       > ; note: doing SAP to pointer coercion (cost 20)
       >
       > ; ==>
       > ;   (CFFI:TRANSLATE-FROM-FOREIGN ENCHANT::FILE
       > ;                                #<CFFI::FOREIGN-STRING-TYPE :UTF-8>)
       > ;
       > ; note: doing SAP to pointer coercion (cost 20)
       >
       >
       > ; wrote /build/source/enchant-tmpGHU3ALSV.fasl
       > ; compilation finished in 0:00:00.057
       > ;
       > ; compilation unit aborted
       > ;   caught 1 fatal ERROR condition
       > ;   printed 7 notes
       > BUILD FAILED: Unable to load any of the alternatives:
       >    ((:DEFAULT "libenchant-2") (:DEFAULT "libenchant"))
       For full logs, run:
         nix log /nix/store/lca47a3h3cnz7rd3063ldjsi20hvqkzm-sbcl-enchant-20241012-git.drv
error: Cannot build '/nix/store/ndrislgbw7pcs4a4pjrdc22xgk7rqd9p-nyxt-4.0.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3v6fc5vlbr5va6yg679953smcmb04cva-nyxt-4.0.0
```
