From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprlax: init at 1.3.2
Date: Tue, 30 Sep 2025 14:27:06 +0000
Message-ID: <447482.rc2391767597@nixpkgs.nixlore.dev>
In-Reply-To: <447482.r3285135889@nixpkgs.nixlore.dev>
References: <447482@nixpkgs.nixlore.dev> <447482.r3285135889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447482#discussion_r2391767597
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2111,6 +2111,10 @@ with pkgs;
>      stdenv = gcc15Stdenv;
>    };
>  
> +  hyprlax = callPackage ../by-name/hy/hyprlax/package.nix {
> +    stdenv = gcc15Stdenv;
> +  };
> +

```suggestion

```
1. `by-name` already automatically populates `pkgs` namespace, this line is not needed.
2. instead of overriding args in the `callPackage` call, specify them in the package recipe itself: https://github.com/NixOS/nixpkgs/blob/941a243895317ebac68794b5ec5c8936d48b6eea/pkgs/by-name/README.md#changing-implicit-attribute-defaults
