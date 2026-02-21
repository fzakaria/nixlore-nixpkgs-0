From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kara: 0.8.0 -> 0.8.0-unstable-2026-02-20
Date: Sat, 21 Feb 2026 15:36:17 +0000
Message-ID: <492805.rc2836286489@nixpkgs.nixlore.dev>
In-Reply-To: <492805.patch.07b1a0c4078e@nixpkgs.nixlore.dev>
References: <492805@nixpkgs.nixlore.dev> <492805.patch.07b1a0c4078e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492805#discussion_r2836286489
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kara/package.nix b/pkgs/by-name/ka/kara/package.nix
> @@ -7,22 +7,41 @@
> [...]
> -    hash = "sha256-gdYwgHNnkvayd7GK9H8AZHeKL589hU6MN9DXiUkSU3A=";
> +    rev = "2c9f7926d2da41324e9f56355be314a5c76fe022";
> +    hash = "sha256-SqFEtz4X9ZbzA4hEgHLDIqhQE0kuB6ht5i1gyFeEHyM=";
>    };
>  
> -  installPhase = ''
> -    runHook preInstall
> +  nativeBuildInputs = with pkgs; [

`callPackage` does not work like this; you do not use `pkgs` directly. You have to add `cmake`, `extra-cmake-modules`, and `qt6` to the top of this file, and then remove this `with pkgs;` here. The `pkgs` in your `with pkgs.kdePackages;` is similarly redundant. This is why it's failing to evaluate and build.

There are a lot of docs for `callPackage`, see:
- https://nix.dev/tutorials/callpackage.html
- https://nixos.org/guides/nix-pills/13-callpackage-design-pattern.html
- Various parts of the manual at https://nixos.org/manual/nixpkgs/unstable/
