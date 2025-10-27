From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages: define tcl8Packages and tcl9Packages
Date: Mon, 27 Oct 2025 13:10:59 +0000
Message-ID: <433414.rc2465616599@nixpkgs.nixlore.dev>
In-Reply-To: <433414.rc2433166112@nixpkgs.nixlore.dev>
References: <433414@nixpkgs.nixlore.dev> <433414.rc2433166112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433414#discussion_r2465616599
X-GitHub-Login: fgaz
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

I'm not sure I understand your question. [`recurseIntoAttrs`](https://noogle.dev/f/lib/recurseIntoAttrs)/[`dontRecurseIntoAttrs`](https://noogle.dev/f/lib/dontRecurseIntoAttrs) is just a hint for `nix search` / https://search.nixos.org / other tools. The package set is still available for use in nix code, it's just hidden from display in some places.
