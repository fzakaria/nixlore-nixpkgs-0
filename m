From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.skidl: fix build
Date: Mon, 24 Aug 2026 05:50:02 +0000
Message-ID: <535053.rc3840976520@nixpkgs.nixlore.dev>
In-Reply-To: <535053.rc3839888991@nixpkgs.nixlore.dev>
References: <535053@nixpkgs.nixlore.dev> <535053.rc3839888991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535053#discussion_r3840976520
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skidl/default.nix b/pkgs/development/python-modules/skidl/default.nix
> @@ -21,16 +21,15 @@ buildPythonPackage rec {
> [...]
>      graphviz
>      sexpdata
> +    simp-sexp
>    ];
>  
>    # Checks require availability of the kicad symbol libraries.
>    doCheck = false;
> -  pythonImportsCheck = [ "skidl" ];

Importing `skidl` creates `skidl_REPL.log` in the current directory. The standard import check runs from `$out`, so the log becomes part of the package output. I had added a custom `installCheckPhase` that ran from `$TMPDIR`, but removed it after the earlier review. I left `doCheck` disabled because the upstream tests expect the KiCad symbol libraries. This is why I also removed the import check.

This reduces the automated test coverage of the derivation, but if retaining an import check is preferable, I can look into disabling or redirecting SKiDL’s import-time logging in a followup.
