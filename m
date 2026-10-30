From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: do not pull in python on Windows
Date: Fri, 30 Oct 2026 16:45:03 +0000
Message-ID: <580968.rc4426111799@nixpkgs.nixlore.dev>
In-Reply-To: <580968.patch.59ae0951e158@nixpkgs.nixlore.dev>
References: <580968@nixpkgs.nixlore.dev> <580968.patch.59ae0951e158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580968#discussion_r4426111799
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -60,6 +60,8 @@ let
>    isDarwinStatic = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic;
>    inherit (stdenv.hostPlatform) isMusl isAarch64 isWindows;
>    noSanitizers = !haveLibc || bareMetal || isMusl || isDarwinStatic || isWindows;
> +  havePython3 =
> +    !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic) && !stdenv.hostPlatform.isWindows;

```suggestion
  havePython3 =
    # Broken on this platform because ...
    !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic)
    # Broken on this platform because ...
    && !stdenv.hostPlatform.isWindows;
```
I would do something like that
