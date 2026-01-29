From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Thu, 29 Jan 2026 17:05:03 +0000
Message-ID: <484655.rc2742653061@nixpkgs.nixlore.dev>
In-Reply-To: <484655.rc2737151273@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev> <484655.rc2737151273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#discussion_r2742653061
X-GitHub-Login: eureka-cpu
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

Ah yeah that happens a lot, I don't personally have an issue with that but no worries
