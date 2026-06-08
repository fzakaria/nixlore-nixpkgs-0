From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isl{,_0_2{0,3,7}}, libffi{,Real,_3_3}, darwin.libffi: using `nixpkgs.hostPlatform.gcc.arch` as the value of config `--with-gcc-arch`
Date: Mon, 08 Jun 2026 20:41:51 +0000
Message-ID: <528642.c4653345999@nixpkgs.nixlore.dev>
In-Reply-To: <528642@nixpkgs.nixlore.dev>
References: <528642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528642#issuecomment-4653345999
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  buildPhase = ''
    before=${nixpkgs.pkgs.stdenv.cc}/nix-support/cc-cflags-before
    echo $before
    awk 1 $before
  '';
```
```sh
/nix/store/87a7nxihwx35fdmrav9nlvf6hxpzwyiq-gcc-wrapper-15.2.0/nix-support/cc-cflags-before
-fno-omit-frame-pointer -mno-omit-leaf-frame-pointer -march=skylake -mtune=skylake
```
