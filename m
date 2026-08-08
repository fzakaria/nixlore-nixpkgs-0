From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Sat, 08 Aug 2026 21:10:28 +0000
Message-ID: <443747.rc3741658392@nixpkgs.nixlore.dev>
In-Reply-To: <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3741658392
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  stdenv,
> +  buildPackages,
> +  fetchFromGitHub,
> +  gnused,
> +  systemdMinimal,
> +  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
> +  xinetd,
> +  xinetdSupport ? lib.meta.availableOn stdenv.hostPlatform xinetd,

```suggestion
  xinetdSupport ? lib.meta.availableOn stdenv.hostPlatform xinetd,
  versionCheckHook,
```
See below
