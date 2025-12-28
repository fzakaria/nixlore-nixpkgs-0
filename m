From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 28 Dec 2025 19:07:57 +0000
Message-ID: <453557.rc2649875465@nixpkgs.nixlore.dev>
In-Reply-To: <453557.rc2649837249@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.rc2649837249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r2649875465
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/account-utils/package.nix b/pkgs/by-name/ac/account-utils/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    systemdLibs
> +    libxcrypt
> +    libeconf
> +    libcap
> +  ]
> +  ++ lib.optional selinuxSupport libselinux;
> +
> +  env.NIX_CFLAGS_COMPILE = "-ffat-lto-objects";

Maybe we have newer dependencies or something. The error does not really help me:
```
[59/85] Linking target newuidmap
FAILED: [code=1] newuidmap 
gcc  -o newuidmap newuidmap.p/src_newxidmap.c.o newuidmap.p/src_map_range.c.o -flto -Wl,--as-needed -Wl,--no-undefined -pie -Wl,--start-group libclient.a libcommon.a /nix/store/q5fmjr9s9968bkv5bm3al5517x27bm19-systemd-minimal-libs-258.2/lib/libsystemd.so -Wl,--end-group
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: /build/ccKTyRN2.ltrans0.ltrans.o: in function `main':
<artificial>:(.text.startup+0x1d2): undefined reference to `startswith'
collect2: error: ld returned 1 exit status
```
Switching to `clangStdenv` looks more concrete but still no idea:
```
[53/85] Linking target pwaccessd
FAILED: [code=1] pwaccessd 
clang  -o pwaccessd pwaccessd.p/src_pwaccessd.c.o pwaccessd.p/src_varlink-org.openSUSE.pwaccess.c.o pwaccessd.p/src_varlink-service-common.c.o -flto -Wl,--as-needed -Wl,--no-undefined -pie -Wl,--start-group libcommon.a /nix/store/q5fmjr9s9968bkv5bm3al5517x27bm19-systemd-minimal-libs-258.2/lib/libsystemd.so /nix/store/06dqjacsjv5gdgfhva8k3jjzsx8hx9nq-libxcrypt-4.5.2/lib/libcrypt.so /nix/store/zw84fnn5rm8fgxnfbpy4l36hw2fll8f5-libeconf-0.8.0/lib/libeconf.so -Wl,--end-group
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: libcommon.a: error adding symbols: archive has no index; run ranlib to add one
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```
