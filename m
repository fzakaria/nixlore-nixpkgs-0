From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.uring:_2.7.0_=E2=86=92_2.15.0;_oc?= =?utf-8?q?amlPackages.eio:_1.3_=E2=86=92_1.4?=
Date: Mon, 27 Jul 2026 16:31:43 +0000
Message-ID: <524459.rc3659076234@nixpkgs.nixlore.dev>
In-Reply-To: <524459.rc3657893998@nixpkgs.nixlore.dev>
References: <524459@nixpkgs.nixlore.dev> <524459.rc3657893998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524459#discussion_r3659076234
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/eio/default.nix b/pkgs/development/ocaml-modules/eio/default.nix
> @@ -52,6 +53,8 @@ buildDunePackage {
>      inherit (param) hash;
>    };
>  
> +  buildInputs = lib.optional (lib.versionAtLeast finalAttrs.version "1.4") dune-configurator;

https://opam.ocaml.org/packages/dune-configurator/

> dune-configurator is a small library that helps writing OCaml scripts that test features available on the system, in order to generate config.h files for instance. Among other things, dune-configurator allows one to:
-test if a C program compiles
-query pkg-config
-import #define from OCaml header files
-generate config.h file
    
Definetly a nativeBuildInput, and all the other packages should use that too
