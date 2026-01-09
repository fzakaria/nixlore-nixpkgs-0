From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Fri, 09 Jan 2026 19:26:01 +0000
Message-ID: <478194.rc2677372928@nixpkgs.nixlore.dev>
In-Reply-To: <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev> <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#discussion_r2677372928
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
> @@ -27,21 +22,26 @@ let
> [...]
> +  '';
>    patches = [
>      # fixes darwin build
>      ./smartmontools.patch
>    ];
>    postPatch = ''
> -    cp -v ${driverdb} drivedb.h
> +    cp -v ${finalAttrs.drivedb} drivedb.h

If possible, prefer using symlinks to other derivations instead of copying.

Also, we can use the shell variable created for the derivation attr.

```suggestion
    ln -s "$drivedb" drivedb.h
```
