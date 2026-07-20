From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: nixos/test-driver: expose as a python library
Date: Mon, 20 Jul 2026 15:25:47 +0000
Message-ID: <543820.rc3615442597@nixpkgs.nixlore.dev>
In-Reply-To: <543820.rc3615420106@nixpkgs.nixlore.dev>
References: <543820@nixpkgs.nixlore.dev> <543820.rc3615420106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543820#discussion_r3615442597
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11753,6 +11753,10 @@ self: super: with self; {
>      nixl = pkgs.nixl.override { python3Packages = self; };
>    };
>  
> +  nixos-test-driver = toPythonModule (
> +    callPackage ../../nixos/lib/test-driver { enableRuntimeDeps = false; }

Is it possible that this is indeed a problem here but the `pkgs.nixos-test-driver` package does not suffer from it and is the only one used by the real tests, while this here is practically only for IDEs as a dep?

I think if we go that way we should have only one central callpackage call in nixpkgs for the whole package. Otherwise it's difficult to explain why we have two driver packages.
