From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Wed, 28 Jan 2026 23:50:35 +0000
Message-ID: <484655.rc2739115171@nixpkgs.nixlore.dev>
In-Reply-To: <484655.rc2737157442@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev> <484655.rc2737157442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#discussion_r2739115171
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlformat/generic.nix b/pkgs/development/ocaml-modules/ocamlformat/generic.nix
> @@ -65,7 +65,7 @@ rec {
>          "0.9.0";
>    };
>  
> -  cmdliner_v = if lib.versionAtLeast version "0.21.0" then cmdliner_1_1 else cmdliner_1_0;
> +  cmdliner_v = if lib.versionAtLeast version "0.21.0" then cmdliner_1 else cmdliner_1_0;

For the sake of your argument, if you bump `cmdliner_1` to `1.4` and it breaks this package, you'd need to then add `cmdliner_1_3` anyway and then use that here. What I'm suggesting is you just go ahead and do that so the package continues to build and it's more explicit/legible. The only time you'd need to update it is if the package gets bumped and the library version requirement changes.
