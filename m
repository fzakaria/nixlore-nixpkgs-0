From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 10.2.2 -> 11.0.0
Date: Sat, 28 Mar 2026 19:00:43 +0000
Message-ID: <502485.rc3005186987@nixpkgs.nixlore.dev>
In-Reply-To: <502485.patch.734846393f8c@nixpkgs.nixlore.dev>
References: <502485@nixpkgs.nixlore.dev> <502485.patch.734846393f8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502485#discussion_r3005186987
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
> @@ -449,7 +461,7 @@ stdenv.mkDerivation (finalAttrs: {
>      }
>      # userOnly: https://qemu.readthedocs.io/en/v9.0.2/user/main.html
>      // lib.optionalAttrs userOnly {
> -      platforms = with lib.platforms; (linux ++ freebsd ++ openbsd ++ netbsd);
> +      platforms = with lib.platforms; lib.intersectLists _64bit (linux ++ freebsd ++ openbsd ++ netbsd);

```suggestion
      platforms = with lib.systems.inspect; patternLogicalAnd patterns.is64Bit [ patterns.isLinux patterns.isBSD ];
```
