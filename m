From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{deltalake,daft}: fix rust build
Date: Sat, 14 Nov 2026 21:57:14 +0000
Message-ID: <588315.rc4575811419@nixpkgs.nixlore.dev>
In-Reply-To: <588315.patch.485890973118@nixpkgs.nixlore.dev>
References: <588315@nixpkgs.nixlore.dev> <588315.patch.485890973118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588315#discussion_r4575811419
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4356,7 +4356,7 @@ self: super: with self; {
>  
>    deltachat2 = callPackage ../development/python-modules/deltachat2 { };
>  
> -  deltalake = callPackage ../development/python-modules/deltalake { };
> +  deltalake = callPackage ../development/python-modules/deltalake { zstd-c = pkgs.zstd; };

```suggestion
  deltalake = callPackage ../development/python-modules/deltalake { inherit (pkgs) zstd; };
```
