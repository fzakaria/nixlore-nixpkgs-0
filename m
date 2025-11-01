From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate python3Packages with toPythonApplication to by-name
Date: Sat, 01 Nov 2025 00:40:09 +0000
Message-ID: <454559.rc2483012480@nixpkgs.nixlore.dev>
In-Reply-To: <454559.rc2479168948@nixpkgs.nixlore.dev>
References: <454559@nixpkgs.nixlore.dev> <454559.rc2479168948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454559#discussion_r2483012480
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acquire/package.nix b/pkgs/by-name/ac/acquire/package.nix
> @@ -0,0 +1 @@
> +{ python3Packages }: with python3Packages; toPythonApplication acquire

Hmm. This seems too complex, but does seem to work?

```nix
{
  lib,
  python3Packages,
  ...
}@args:
let
  # These bindings vary per-package...
  topLevelName = "actdiag";
  pyName = "actdiag";
  pyPackages = python3Packages;
  pyPkg = pyPackages.${pyName};
  # The formal arguments of this function.
  ourArgNames = [
    "lib"
    "python3Packages"
  ];
 
  # ...and these don't

  # The arguments to override with.
  overrideArgs = lib.intersectAttrs pyPkg.override.__functionArgs args;
  # Arguments that were passed to this function, but are neither formal
  # arguments of this function nor the python module's function.
  extraArgNames = lib.subtractLists (builtins.attrNames overrideArgs) (
    lib.subtractLists ourArgNames (builtins.attrNames args)
  );
in
if (builtins.length extraArgNames) == 0 then
  pyPackages.toPythonApplication (pyPkg.override overrideArgs)
else if (builtins.length extraArgNames) == 1 then
  throw "package '${topLevelName}' called with unexpected argument '${builtins.head extraArgNames}'"
else
  throw "package '${topLevelName}' called with unexpected arguments ${
    builtins.concatStringsSep ", " (map (x: "'${x}'") extraArgNames)
  }"
```
