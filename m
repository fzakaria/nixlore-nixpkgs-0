From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Mon, 03 Aug 2026 22:23:16 +0000
Message-ID: <544993.rc3708084580@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc3686241964@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc3686241964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3708084580
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide/default.nix b/pkgs/development/rocq-modules/rocqide/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  '';
> +
> +  # Override the whole installPhase since useDune=true still uses broken `coq`
> +  # related commands that fail currently
> +  # [/pkgs/build-support/rocq/default.nix#L225]
> +  installPhase = ''
> +    runHook preInstall
> +    dune install --prefix $out ${pname}

I am unsure how to proceed otherwise since RocqIDE is only looking in its build folder for `coqidetop`, not in the PATH or ROCQPATH <https://github.com/rocq-prover/rocq/blob/6df5ae331262750d9fc2d115dd2198a6373e4dd0/lib/system.ml#L425>

Just adding a
```ocaml
  print_endline (dir ^ top ^ exe) ;
```
in `lib/system.ml` in the source code of Rocq for calls to `get_toplevel_path` from <https://github.com/rocq-prover/rocq/blob/6df5ae331262750d9fc2d115dd2198a6373e4dd0/ide/rocqide/ideutils.ml#L409>
```ocaml
          let new_prog = System.get_toplevel_path "coqidetop"
```
simply returns `./_build/install/default/bin/coqidetop`, aka where I built RocqIDE, and thus will only search for `${rocqPackages.rocqide}/bin/coqidetop` without an explicit `-topdir` argument.

*If I understood things correctly*

EDIT: used permalinks for Rocq source code
