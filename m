From: "cottand" <cottand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: go build with 1.25 no longer static
Date: Wed, 07 Jan 2026 14:58:03 +0000
Message-ID: <456953.c3719264939@nixpkgs.nixlore.dev>
In-Reply-To: <456953@nixpkgs.nixlore.dev>
References: <456953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456953#issuecomment-3719264939
X-GitHub-Login: cottand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @LunNova @zowoq we're actually still seeing non static binaries when cross-compiling Go (`aarch64-darwin` -> `x86_64-linux`). The following build fails altogether, because  we have `-extldflags=-static`:

```nix
let
    crossPkgs = import nixpkgs { localSystem = "aarch64-darwin"; crossSystem = "x86_64-linux"; };
in
crossPkgs.buildGoModule {
    inherit version;
    vendorHash = null;
    pname = name;
    src = ./test;
    env.CGO_ENABLED = "0";
    ldflags = [ "-s" "-w" "-extldflags=-static" ];
    subPackages = [ "sub1" ];
};
```

```
> /nix/store/x7lyic82b4g8i9492wm87wp99sv4m7my-x86_64-unknown-linux-gnu-gcc-wrapper-15.2.0/bin/x86_64-unknown-linux-gnu-gcc -m64 -s -o $WORK/b001/exe/a.out -Wl,--compress-debug-sections=zlib /private/tmp/nix-build-service.mpa.k8s-x86_64-unknown-linux-gnu-f704881.drv-0/go-link-1210642550/go.o -no-pie -static
> /nix/store/kf3h6f4xil8y4ynpvjzm4zzbpwcbv7rk-x86_64-unknown-linux-gnu-binutils-2.44/bin/x86_64-unknown-linux-gnu-ld: cannot find -lc: No such file or directory
> /nix/store/kf3h6f4xil8y4ynpvjzm4zzbpwcbv7rk-x86_64-unknown-linux-gnu-binutils-2.44/bin/x86_64-unknown-linux-gnu-ld: have you installed the static version of the c library ?
> collect2: error: ld returned 1 exit status
```

...for a hello world go binary with no dependencies at all.

Happy to open a new issue if you would prefer to not re-open this one
