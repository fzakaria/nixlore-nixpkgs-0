From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvswitch: 3.6.1 -> 3.7.0
Date: Wed, 18 Feb 2026 22:45:50 +0000
Message-ID: <491800.rc2824813061@nixpkgs.nixlore.dev>
In-Reply-To: <491800.patch.a201cc337c45@nixpkgs.nixlore.dev>
References: <491800@nixpkgs.nixlore.dev> <491800.patch.a201cc337c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491800#discussion_r2824813061
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
> @@ -171,9 +171,6 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        adamcstephens
>        booxter
> -      kmcopper
> -      netixx
> -      xddxdd
>      ];
>      platforms = lib.platforms.linux;

```suggestion
    pkgConfigModules = [
      "libofproto"
      "libopenvswitch"
      "libovsdb"
      "libsflow"
    ];
    platforms = lib.platforms.linux;
```

Maybe we can add meta.pkgConfigModules and passthru.tests.pkg-config to check pkg-config files:

```
pkg-config = testers.hasPkgConfigModules {
  package = finalAttrs.finalPackage;
};
```

What do you think?
