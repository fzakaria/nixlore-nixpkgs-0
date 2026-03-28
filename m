From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 10.2.2 -> 11.0.0
Date: Sat, 28 Mar 2026 18:59:14 +0000
Message-ID: <502485.rc3005184910@nixpkgs.nixlore.dev>
In-Reply-To: <502485.patch.734846393f8c@nixpkgs.nixlore.dev>
References: <502485@nixpkgs.nixlore.dev> <502485.patch.734846393f8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502485#discussion_r3005184910
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
> @@ -440,7 +452,7 @@ stdenv.mkDerivation (finalAttrs: {
>        license = lib.licenses.gpl2Plus;
>        maintainers = with lib.maintainers; [ qyliss ];
>        teams = lib.optionals xenSupport xen.meta.teams;
> -      platforms = lib.platforms.unix;
> +      platforms = lib.intersectLists lib.platforms._64bit lib.platforms.unix;

```suggestion
      platforms = with lib.systems.inspect; patternLogicalAnd patterns.is64Bit patterns.isUnix;
```
