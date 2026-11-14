From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{deltalake,daft}: fix rust build
Date: Sat, 14 Nov 2026 21:57:04 +0000
Message-ID: <588315.rc4575810810@nixpkgs.nixlore.dev>
In-Reply-To: <588315.patch.485890973118@nixpkgs.nixlore.dev>
References: <588315@nixpkgs.nixlore.dev> <588315.patch.485890973118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588315#discussion_r4575810810
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4061,7 +4061,7 @@ self: super: with self; {
>  
>    daff = callPackage ../development/python-modules/daff { };
>  
> -  daft = callPackage ../development/python-modules/daft { };
> +  daft = callPackage ../development/python-modules/daft { zstd-c = pkgs.zstd; };

```suggestion
  daft = callPackage ../development/python-modules/daft { inherit (pkgs) zstd; };
```
