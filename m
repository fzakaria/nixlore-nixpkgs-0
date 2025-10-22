From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creduce: fix build with cmake4
Date: Wed, 22 Oct 2025 00:31:56 +0000
Message-ID: <454157.rc2450042668@nixpkgs.nixlore.dev>
In-Reply-To: <454157.patch.b0912adb84c6@nixpkgs.nixlore.dev>
References: <454157@nixpkgs.nixlore.dev> <454157.patch.b0912adb84c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454157#discussion_r2450042668
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/creduce/default.nix b/pkgs/development/tools/misc/creduce/default.nix
> @@ -32,6 +32,10 @@ stdenv.mkDerivation {
>          lscpu ${util-linux}/bin/lscpu
>      '';
>  
> +  cmakeFlags = [
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
> +  ];
> +

This won't fail if upstream updates the minimum required version, so using `substituteInPlace` is preferred over this.

The below works: (I also changed the pre-existing `substituteInPlace` to use `--replace-fail` too.)
```
  postPatch = ''
    substituteInPlace {clex,clang_delta,delta,unifdef,creduce,.}/CMakeLists.txt --replace-fail \
    "cmake_minimum_required(VERSION 2.8.12)" "cmake_minimum_required(VERSION 3.10)"
  ''
  +
    # On Linux, c-reduce's preferred way to reason about
    # the cpu architecture/topology is to use 'lscpu',
    # so let's make sure it knows where to find it:
    lib.optionalString stdenv.hostPlatform.isLinux ''
      substituteInPlace creduce/creduce_utils.pm --replace-fail \
        lscpu ${util-linux}/bin/lscpu
    '';
```

```suggestion
```
