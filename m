From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages: define tcl8Packages and tcl9Packages
Date: Mon, 27 Oct 2025 11:45:57 +0000
Message-ID: <433414.rc2465353050@nixpkgs.nixlore.dev>
In-Reply-To: <433414.rc2433166112@nixpkgs.nixlore.dev>
References: <433414@nixpkgs.nixlore.dev> <433414.rc2433166112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433414#discussion_r2465353050
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6617,10 +6617,21 @@ with pkgs;
>    tcl-8_6 = callPackage ../development/interpreters/tcl/8.6.nix { };
>    tcl-9_0 = callPackage ../development/interpreters/tcl/9.0.nix { };
>  
> -  # We don't need versioned package sets thanks to the tcl stubs mechanism
> -  tclPackages = recurseIntoAttrs (callPackage ./tcl-packages.nix { });
> +  tclPackages = tcl8Packages;

I agree, but how should `callPackage` select a set for "applications"?

How about this?
```nix
{ lib
, tclPackages ? tcl9Packages,
, tcl9Packages
}: null
```
