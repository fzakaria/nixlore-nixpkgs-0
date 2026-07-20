From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: nixos/test-driver: expose as a python library
Date: Mon, 20 Jul 2026 19:29:54 +0000
Message-ID: <543820.rc3616988745@nixpkgs.nixlore.dev>
In-Reply-To: <543820.rc3615420106@nixpkgs.nixlore.dev>
References: <543820@nixpkgs.nixlore.dev> <543820.rc3615420106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543820#discussion_r3616988745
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

> i wonder if/why this catches the right `systemd` package... There is one in the python packages that shadows `pkgs.systemd`.

I don't think that's true anymore. There used to be a `systemd` python package, but it has been renamed by now:

>  systemd = throw "systemd was removed because it was misnamed; use systemd-python instead"; # added 2025-11-09

But I am not 100% sure if the throw doesn't shadow the systemd package.

> I think if we go that way we should have only one central callpackage call in nixpkgs for the whole package.

Yes. I agree here. This is not ideal yet.
