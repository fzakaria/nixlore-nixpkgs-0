From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysql-shell: 8.4.6 -> 8.4.8, mysql-shell-innovation: 9.4.0 -> 9.6.0
Date: Fri, 23 Jan 2026 13:41:37 +0000
Message-ID: <465893.rc2721241683@nixpkgs.nixlore.dev>
In-Reply-To: <465893.patch.bdd88971af8a@nixpkgs.nixlore.dev>
References: <465893@nixpkgs.nixlore.dev> <465893.patch.bdd88971af8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465893#discussion_r2721241683
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -503,7 +503,16 @@ with pkgs;
> [...]
> -        stdenv = if stdenv.cc.isClang then llvmPackages_19.stdenv else stdenv;
> +        stdenv =
> +          let
> +            cc = stdenv.cc;
> +          in
> +          if cc.isClang then
> +            llvmPackages_19.stdenv
> +          else if cc.isGNU then

```suggestion
          if stdenv.cc.isClang then
            llvmPackages_19.stdenv
          else if stdenv.cc.isGNU then
```
