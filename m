From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Thu, 29 Jan 2026 06:25:48 +0000
Message-ID: <484655.rc2740150023@nixpkgs.nixlore.dev>
In-Reply-To: <484655.rc2737151273@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev> <484655.rc2737151273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#discussion_r2740150023
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -244,13 +244,11 @@ let
> [...]
> -        cmdliner = if lib.versionAtLeast ocaml.version "4.08" then cmdliner_1_1 else cmdliner_1_0;
> +        cmdliner = callPackage ../development/ocaml-modules/cmdliner { };
> 
> -        cmdliner_1_0 = callPackage ../development/ocaml-modules/cmdliner/1_0.nix { };
> +        cmdliner_1_0 = cmdliner.override { version = "1.0.4"; };
> 
> -        cmdliner_1_1 = callPackage ../development/ocaml-modules/cmdliner/1_1.nix { };
> +        cmdliner_1 = cmdliner.override { version = "1.3.0"; };

> I assumed it was a typo

It’s more a deliberate choice not to change the attribute name.

For comparison, assume the API of your favorite library changed the names of the functions on every update…
