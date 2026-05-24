From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Sun, 24 May 2026 21:40:10 +0000
Message-ID: <522847.rc3295341232@nixpkgs.nixlore.dev>
In-Reply-To: <522847.rc3293951084@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.rc3293951084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3295341232
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3842,9 +3842,12 @@ with pkgs;
> [...]
> -          && stdenv.buildPlatform.isx86_64
>          then
> -          overrideCC stdenv gnat-bootstrap14
> +          stdenv.override {
> +            cc = gnat-bootstrap14;
> +            allowedRequisites = null;
> +            extraBuildInputs = lib.optional stdenv.hostPlatform.isDarwin clang.cc;
> +          }

I don’t fully understand this change yet, but not adding `clang.cc` as `extraBuildInputs` breaks the build.

If I drop it, I start seeing header / libc++ incompatibility issues and broken configure checks, and during feature detection:

```text id="n4zv8m"
configure:6952: gcc -o conftest ...
conftest.c:78:6: warning: conflicting types for built-in function 'bcmp'
conftest.c:79:6: warning: conflicting types for built-in function 'bcopy'
conftest.c:81:6: warning: conflicting types for built-in function 'bzero'
conftest.c:82:6: warning: conflicting types for built-in function 'calloc'
```

With `clang.cc` added, these issues disappear and the build completes successfully.

My current hypothesis is that this is less about the linker itself and more about establishing a consistent Darwin toolchain environment (headers + runtime + compiler driver). Something in the GCC-driven invocation still seems to pull in system toolchain pieces inconsistently.

In fact, after removing the `bintoolsDualAs` injection:

```diff id="8qk4x2"
- bintools = bintoolsDualAs;
```

the build also works, which suggests the issue is broader than a pure linker problem. This may also explain the earlier duplicate rpath warnings, since the toolchain selection appears to become unstable when multiple bintools/toolchain sources are mixed.
