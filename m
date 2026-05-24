From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Sun, 24 May 2026 21:22:15 +0000
Message-ID: <522847.rc3295321770@nixpkgs.nixlore.dev>
In-Reply-To: <522847.rc3293948181@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.rc3293948181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3295321770
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -175,7 +178,8 @@ let
>        # We pick "/" path to effectively avoid sysroot offset and make it work
>        # as a native case.
>        # Darwin requires using the SDK as the sysroot for `SDKROOT` to work correctly.
> -      "--with-build-sysroot=${if targetPlatform.isDarwin then apple-sdk.sdkroot else "/"}"
> +      "--with-sysroot=${if targetPlatform.isDarwin then appleSdk.sdkroot else "/"}"

Yes. If I remove it and rely only on `--with-build-sysroot`, the build fails during configure checks in stage 2.

Specifically, `libcody` fails to configure with:

```text
configure: error: C++ compiler cannot create executables
```

And in `config.log` the root cause is:

```text
ld: library not found for -lSystem
collect2: error: ld returned 1 exit status
```

The compiler cannot link a trivial program, which indicates the toolchain needs a valid sysroot during configure.

From [GCC’s docs](https://gcc.gnu.org/install/build.html):

- `--with-sysroot=dir`: sets the sysroot used by the installed compiler and during early configuration tests
- `--with-build-sysroot=dir`: only affects building GCC’s target runtime libraries, and only in conjunction with `--with-sysroot`

So `--with-build-sysroot` alone is not sufficient; `--with-sysroot` is required.
