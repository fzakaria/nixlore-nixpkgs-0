From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: riscv bootstrap
Date: Wed, 07 Oct 2026 18:54:45 +0000
Message-ID: <569501.rc4210753121@nixpkgs.nixlore.dev>
In-Reply-To: <569501.patch.5ac7e1835772@nixpkgs.nixlore.dev>
References: <569501@nixpkgs.nixlore.dev> <569501.patch.5ac7e1835772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569501#discussion_r4210753121
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -207,6 +207,13 @@ let
>      # will refer to the "hello" package built for the ARM6-based
>      # Raspberry Pi.
>      pkgsCross = lib.mapAttrs (n: crossSystem: nixpkgsFun { inherit crossSystem; }) lib.systems.examples;
> +    pkgsReverseCross = lib.mapAttrs (

I'm not sure who to approach with this change.  It's a very strange thing to do.  Anything you do using it will require multiple build systems or an emulator, and I couldn't find any obvious precedent.
