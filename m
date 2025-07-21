From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplipWithPlugin: remove assert
Date: Mon, 21 Jul 2025 16:16:42 +0000
Message-ID: <427183.rc2219660085@nixpkgs.nixlore.dev>
In-Reply-To: <427183.patch.715d372a0c89@nixpkgs.nixlore.dev>
References: <427183@nixpkgs.nixlore.dev> <427183.patch.715d372a0c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427183#discussion_r2219660085
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
> @@ -362,13 +356,7 @@ python3Packages.buildPythonApplication {
> [...]
> -    platforms = [
> -      "i686-linux"
> -      "x86_64-linux"
> -      "armv6l-linux"
> -      "armv7l-linux"
> -      "aarch64-linux"
> -    ];
> +    platforms = lib.attrNames hplipPlatforms;

Previously the assertion was predicated on `withPlugin`. Does that imply the supported platforms are different when that parameter is enabled?

should this be something like:

```nix
platforms =
  if withPlugin then
    builtins.attrNames hplipPlatforms
  else
    lib.platforms.linux;
```
