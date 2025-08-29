From: "leguteape" <leguteape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-persistenced
Date: Fri, 29 Aug 2025 16:47:42 +0000
Message-ID: <437066.c3237641147@nixpkgs.nixlore.dev>
In-Reply-To: <437066@nixpkgs.nixlore.dev>
References: <437066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437066#issuecomment-3237641147
X-GitHub-Login: leguteape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this error earlier today and have been trying to solve this for a while. The error in OP is about missing `pkg-config`, which was easy enough to solve with the following.

```nix
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta.overrideAttrs (oldAttrs: {
  passthru =
    oldAttrs.passthru
    // {
      persistenced = oldAttrs.passthru.persistenced.overrideAttrs (perAttrs: {
        nativeBuildInputs = perAttrs.nativeBuildInputs ++ [pkgs.pkg-config];
      });
    };
});

```

But after doing this, I kept running into a few linker errors (shown below) that I just could not figure out. I looked up the missing `crt1.o` errors online and found multiple stack overflow answers for Ubuntu suggesting to install `gcc-multilib`. So, I tried to override `stdenv` with `gccMultiStdenv` to no avail. I also tried overriding it with `gcc_multi.stdenv` but that produced an even stranger _`as` not found_ error. I even tried to install a newer version using `mkDriver` but the results were the same.

If anyone knows more about these errors and how to solve them, that would be great.

```
...
   LINK         _out/Linux_x86_64/nvidia-persistenced.unstripped
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: cannot find crti.o: No such file or directory
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: cannot find -lgcc_s: No such file or directory
collect2: error: ld returned 1 exit status
make: *** [Makefile:139: _out/Linux_x86_64/nvidia-persistenced.unstripped] Error 1
```
