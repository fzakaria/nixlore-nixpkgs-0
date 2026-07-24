From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: nixos/test-driver: expose as a python library
Date: Fri, 24 Jul 2026 08:58:14 +0000
Message-ID: <543820.rc3644209981@nixpkgs.nixlore.dev>
In-Reply-To: <543820.rc3615420106@nixpkgs.nixlore.dev>
References: <543820@nixpkgs.nixlore.dev> <543820.rc3615420106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543820#discussion_r3644209981
X-GitHub-Login: a-kenji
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

Would you prefer the `callPackage` once, and then at the other place we do a `.override`? Or we have a `lib` output, that we then use in the pythonPackages?
