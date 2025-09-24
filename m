From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd.compat: fix LLVM builds
Date: Wed, 24 Sep 2025 16:56:50 +0000
Message-ID: <445833.rc2376434998@nixpkgs.nixlore.dev>
In-Reply-To: <445833.rc2376406439@nixpkgs.nixlore.dev>
References: <445833@nixpkgs.nixlore.dev> <445833.rc2376406439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445833#discussion_r2376434998
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcap/package.nix b/pkgs/by-name/li/libcap/package.nix
> @@ -9,7 +9,7 @@
>    pam ? null,
>    isStatic ? stdenv.hostPlatform.isStatic,
>    go,
> -  withGo ? lib.meta.availableOn stdenv.buildPlatform go && stdenv.hostPlatform.go.GOARCH != null,
> +  withGo ? lib.meta.availableOn stdenv.buildPlatform go && stdenv.hostPlatform.go.GOARCH != null && !stdenv.hostPlatform.useLLVM,

Stuff like this over and over

```
# command-line-arguments
/nix/store/7pzj8cd65ix90bj187mr3s276f4c5p3z-go-1.25.0/share/go/pkg/tool/linux_arm64/link: running aarch64-unknown-linux-musl-clang failed: exit status 1
/nix/store/qzfp8x2l7f9pifmykgism4jy6qxqxan9-aarch64-unknown-linux-musl-clang-wrapper-19.1.7/bin/aarch64-unknown-linux-musl-clang -Wl,--build-id=0xd384678600a3718894a9153c560732bf41e8b47a -o $WORK/b001/exe/a.out -Wl,--export-dynamic-symbol=>
aarch64-unknown-linux-musl-ld: error: relocation R_AARCH64_ABS64 cannot be used against symbol 'type:.eq.sync/atomic.Pointer[net/http.response]'; recompile with -fPIC
>>> defined in /build/go-link-556875929/go.o
>>> referenced by go.go
>>>               /build/go-link-556875929/go.o:(.rodata+0x12E8)
...

aarch64-unknown-linux-musl-ld: error: too many errors emitted, stopping now (use --error-limit=0 to see all errors)
clang: error: linker command failed with exit code 1 (use -v to see invocation)

make[1]: *** [Makefile:67: web] Error 1
make[1]: Leaving directory '/build/libcap-2.76/go'
make: *** [Makefile:13: all] Error 2
```
