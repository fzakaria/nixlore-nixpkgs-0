From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Fri, 25 Jul 2025 16:38:18 +0000
Message-ID: <427615.rc2231579330@nixpkgs.nixlore.dev>
In-Reply-To: <427615.rc2229987706@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.rc2229987706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2231579330
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +  sed-scripts = {
> +    check = ./sed-scripts/${version}-check.sed;
> +    fixes = ./sed-scripts/${version}-fixes.sed;
> +    post_webfilter = ./sed-scripts/${version}-post_webfilter.sed;
> +  };
> +
> +  ## TODO: make this not ugly?
> +  libmaa = builtins.head (builtins.filter (x: x.pname == "libmaa") pkgs.dict.buildInputs);

TLDR: this'll have to be a change just before swashing commits and, for reasons, `libmaa = pkgs.callPackage ../libmaa.nix { };` in the meantime will be used as a less obnoxious way of obtaining dependency x-)

Popping `error: evaluation aborted with the following error message 'lib.customization.callPackageWith: Function called without required argument "libmaa" at /home/s0ands0/git/hub/NixOS/nixpkgs/pkgs/servers/dict/gcide/default.nix:4, did you mean "libmad", "libXau" or "libXaw"?'` with the following change;

> `pkgs/servers/dict/gcide/default.nix` **(diff)**
```diff
 {
   version ? "0.53",
   pkgs ? import <nixpkgs> { },
+  libmaa,
   ...
 }:

 let
@@...@@
-  libmaa = builtins.head (builtins.filter (x: x.pname == "libmaa") pkgs.dict.buildInputs);
@@...@@
 in
```
...  but something like the following seems to work fine;

> `pkgs/servers/dict/gcide/default.nix` **(diff)**
```diff
 let
@@...@@
-  libmaa = builtins.head (builtins.filter (x: x.pname == "libmaa") pkgs.dict.buildInputs);
+  libmaa = pkgs.callPackage ../libmaa.nix { };
@@...@@
 in
```
For clarity/reproducibility, and speed, I'm injecting the Git repo's changes via a `let`/`in` block within my system's `configuration.nix` file.  Because doing it as a Flake `inputs` makes the dev-cycle supper slow as that'll copy everything over-and-over again, ex.
```nix
{
  ...
  # git-nixpkgs
}:

let
  git-nixpkgs = import /home/s0ands0/git/hub/NixOS/nixpkgs { };
in
{
  # ...
  services.dictd = {
    enable = true;
    DBs = with git-nixpkgs.pkgs.dictdDBS; [ gcide ];
    # DBs = with git-nixpkgs.legacyPackages.${pkgs.system}.dictdDBS; [ gcide ];
  };
}
```
> Side note for any readers following along, the commented lines are for if one really wants to use a Git repo as a Flake `inputs`.
>
> And again thanks for that `legacyPackages.${pkgs.system}` hint!
