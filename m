From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tracking: list of package sets
Date: Tue, 27 Jan 2026 16:03:44 +0000
Message-ID: <484418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484418
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i want to get an overview of the list of package sets and how they work
for cleanup purposes and https://github.com/NixOS/rfcs/pull/197

i will try to go through all of these values eventually

### list of packagesets found with @jopejoe's package set finder (+ aliases / versions found through other means)

(i suggest using custom css like https://github.com/FliegendeWurst/GitHub-Ultrawide to view this table)

script
```nix
{
  trace ? false,
  pkgs ? import . { config = import pkgs/top-level/packages-config.nix; },
}:

let
  inherit (pkgs) lib;
  generateInfo =
    path: value:
    let
      result =
        if
          path == [ "AAAAAASomeThingsFailToEvaluate" ]
          || !(lib.isAttrs value)
          || lib.isFunction value
          || lib.isDerivation value
          || value._type or null == "pkgs"
        then
          [ ]
        else if value.recurseForDerivations or false then
          lib.pipe value [
            (lib.mapAttrsToList (
              name: value:
              lib.addErrorContext "while evaluating package set attribute path '${
                lib.showAttrPath (path ++ [ name ])
              }'" (generateInfo (path ++ [ name ]) value)
            ))
            lib.concatLists
          ]
          ++ [
            {
              name = lib.showAttrPath path;
              value = lib.length (lib.attrsToList value);
            }
          ]
        else
          [
            {
              name = lib.showAttrPath path;
              value = lib.length (lib.attrsToList value);
            }
          ];
    in
    lib.traceIf trace "** ${lib.showAttrPath path}" (lib.deepSeq result result);
in
lib.listToAttrs (generateInfo [ ] (lib.recurseIntoAttrs pkgs // { _type = null; }))  
```
generated on `x86_64-linux` commit 0c13c80d7e5aa5f41fea1f1e19223f786eec4da4

not package sets
#keys | attrpaths | defined at | description
--- | --- | --- | ---
4 | `emacsPackages.treesit-grammars`,...
`emacsPackages.manualPackages.treesit-grammars` | https://github.com/NixOS/nixpkgs/blob/f9388edb57701e17e06da94aed383aa2547250d5/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix#L1-L24 | not a package set, just some functions for making combined treesit-grammars packages
3 | `emacsPackages.eaf`,...
`emacsPackages.manualPackages.eaf` | https://github.com/NixOS/nixpkgs/blob/f9388edb57701e17e06da94aed383aa2547250d5/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/package.nix#L5-L17 | not a package set, just `{ withApplication = enabledApps: emacs-application-framework.override { inherit enabledApps; }; }`
1255 | `nixosTests` | https://github.com/NixOS/nixpkgs/blob/88097c3e7404a3ac3969c7dff8ef0c5b5dda9362/pkgs/top-level/all-packages.nix#L151-L166 | not really a package set
494 | `lib` | https://github.com/NixOS/nixpkgs/blob/c066ab53a57f471734a532c64b9f1259a6bb953c/flake.nix#L226-L230 | not a package set
494-499 | `rocqPackages.lib`, `coqPackages.lib`, `agdaPackages.lib`, `dhallPackages.lib`, `python314Packages.lib`, `python313Packages.lib`, `ocamlPackages.reason-native.lib`, `ocamlPackages_latest.reason-native.lib` | - | `lib` with some additional helper functions for the set, not a package set
39 | `qt6.srcs`, `qt6Packages.srcs`, `kdePackages.srcs` | attrset containing all versions and sources for all `qt6` packages | not really a package set
0 | `threads` | https://github.com/NixOS/nixpkgs/blob/f8159fb110823aec35833f82605eacdd41aacb71/pkgs/top-level/all-packages.nix#L6811-L6818 | something with mingw, idk

deprecated package sets
#keys | attrpaths | defined at | description
--- | --- | --- | ---
10288 | `python2Packages`, ...
`python27Packages`, `pypyPackages`, `pypy2Packages`, `pypy27Packages`, `python2.pkgs`, `python2Full.pkgs`, `python27.pkgs`, `python27Full.pkgs`, `pypy.pkgs`, `pypy2.pkgs`, `pypy27.pkgs`  | - | due to be dropped https://github.com/NixOS/nixpkgs/issues/479927
221 | `xorg` | - | due to be dropped https://github.com/NixOS/nixpkgs/issues/479553
27 | `nodePackages_latest` | - | due to be dropped https://github.com/NixOS/nixpkgs/issues/229475
27 | `nodePackages` | - | due to be dropped https://github.com/NixOS/nixpkgs/issues/229475
17 | `gnome2` | - | due to be dropped https://github.com/NixOS/nixpkgs/issues/39976
7 | `dotnetfx40` | - | dropped https://github.com/NixOS/nixpkgs/pull/484400
7 | `dotnetfx35` | - | dropped https://github.com/NixOS/nixpkgs/pull/484400

#keys | attrpaths | ver | gen | defined at | description
--- | --- | --- | --- | --- | ---
31372 | `rPackages` | 0 | 1 | https://github.com/NixOS/nixpkgs/blob/f8159fb110823aec35833f82605eacdd41aacb71/pkgs/top-level/all-packages.nix#L8425-L8429 | mostly **auto-generated** from [cran-packages.json](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/r-modules/cran-packages.json) and other files
24301 | `<root attribute path>` | 0 | 0 | - | top-level package set
19154 | `haskellPackages`, ...
`haskellPackages.buildHaskellPackages`, `haskell.packages.ghcHEAD`, `haskell.packages.ghc9141`, `haskell.packages.ghc914`, `haskell.packages.ghc9123`, `haskell.packages.ghc9122`, `haskell.packages.ghc912`, `haskell.packages.ghc9103`, `haskell.packages.ghc9102`, `haskell.packages.ghc910`, `haskell.packages.ghc984Binary`, `haskell.packages.ghc984`, `haskell.packages.ghc98`, `haskell.packages.ghc967`, `haskell.packages.ghc966DebianBinary`, `haskell.packages.ghc96`, `haskell.packages.ghc948`, `haskell.packages.ghc94`, `haskell.packages.ghc902Binary`, `haskell.packages.native-bignum.ghc910`, `haskell.packages.native-bignum.ghc9102`, `haskell.packages.native-bignum.ghc9103`, `haskell.packages.native-bignum.ghc912`, `haskell.packages.native-bignum.ghc9122`, `haskell.packages.native-bignum.ghc9123`, `haskell.packages.native-bignum.ghc914`, `haskell.packages.native-bignum.ghc9141`, `haskell.packages.native-bignum.ghc94`, `haskell.packages.native-bignum.ghc948`, `haskell.packages.native-bignum.ghc96`, `haskell.packages.native-bignum.ghc967`, `haskell.packages.native-bignum.ghc98`, `haskell.packages.native-bignum.ghc984`, `haskell.packages.native-bignum.ghcHEAD` | 1 | 1 | https://github.com/NixOS/nixpkgs/blob/88097c3e7404a3ac3969c7dff8ef0c5b5dda9362/pkgs/top-level/all-packages.nix#L4455-L4465 https://github.com/NixOS/nixpkgs/blob/1f1d40b124addfa8783e7715a37a3fa17ff62741/pkgs/top-level/haskell-packages.nix#L240-L322 | **auto-generated** from [hackage-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/hackage-packages.nix) with some additional packages sprinkled in [non-hackage-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/non-hackage-packages.nix)
10286 | `python3Packages`, ...
`python314Packages`, `python313Packages`, `python315Packages`, `python312Packages`, `python311Packages`, `python310Packages`, `pypy3Packages`, `pypy311Packages`, `pypy310Packages`, `mopidyPackages.pythonPackages`, <s>`python314Packages.pythonPackages`</s>, <s>`python313Packages.pythonPackages`</s>, `python3.pkgs`, `python3Minimal.pkgs`, `python315.pkgs`, `python315FreeThreading.pkgs`, `python314.pkgs`, `python314FreeThreading.pkgs`, `python313.pkgs`, `python313FreeThreading.pkgs`, `python312.pkgs`, `python311.pkgs`, `python310.pkgs`, `pypy3.pkgs`, `pypy311.pkgs`, `pypy310.pkgs`, `jupyter.pkgs`, `jupyter-all.pkgs` | 1 | 0 | https://github.com/NixOS/nixpkgs/blob/88097c3e7404a3ac3969c7dff8ef0c5b5dda9362/pkgs/top-level/all-packages.nix#L5428 https://github.com/NixOS/nixpkgs/blob/88097c3e7404a3ac3969c7dff8ef0c5b5dda9362/pkgs/top-level/all-packages.nix#L5484-L5489 https://github.com/NixOS/nixpkgs/blob/88097c3e7404a3ac3969c7dff8ef0c5b5dda9362/pkgs/top-level/all-packages.nix#L5493-L5495 https://github.com/NixOS/nixpkgs/blob/885dfe39606cb048546c4b91421d6765ca9d2d36/pkgs/development/interpreters/python/passthrufun.nix#L131 https://github.com/NixOS/nixpkgs/blob/885dfe39606cb048546c4b91421d6765ca9d2d36/pkgs/development/interpreters/python/passthrufun.nix#L30-L109 | large amount of derivations in `pkgs/development/python-modules`, efforts to migrate them to a `by-name` like structure https://github.com/NixOS/nixpkgs/pull/449896
6060 | `emacsPackages.melpaPackages` | 1 | 1 | https://github.com/NixOS/nixpkgs/blob/4bc1989e915f00021f69e6ea5c3e1bce42e85ee9/pkgs/top-level/emacs-packages.nix#L85 https://github.com/NixOS/nixpkgs/blob/4bc1989e915f00021f69e6ea5c3e1bce42e85ee9/pkgs/top-level/emacs-packages.nix#L53-L58 | **auto-generated** from MELPA repo using [recipes-archive-melpa.json](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json)
3284 | `emacsPackages.melpaStablePackages` | 1 | 1 | https://github.com/NixOS/nixpkgs/blob/4bc1989e915f00021f69e6ea5c3e1bce42e85ee9/pkgs/top-level/emacs-packages.nix#L84 https://github.com/NixOS/nixpkgs/blob/4bc1989e915f00021f69e6ea5c3e1bce42e85ee9/pkgs/top-level/emacs-packages.nix#L53-L58 | like `melpaPackages`
496 | `emacsPackages.elpaDevelPackages` | 1 | 1 | https://github.com/NixOS/nixpkgs/blob/4bc1989e915f00021f69e6ea5c3e1bce42e85ee9/pkgs/top-level/emacs-packages.nix#L25-L30 | **auto-generated** from devel ELPA repo in [elpa-devel-generated.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-generated.nix)
487 | `emacsPackages.elpaPackages` | 1 | 1 | https://github.com/NixOS/nixpkgs/blob/4bc1989e915f00021f69e6ea5c3e1bce42e85ee9/pkgs/top-level/emacs-packages.nix#L32-L37 | **auto-generated** from ELPA repo in [elpa-generated.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix)
270 | `emacsPackages.nongnuPackages` | 1 | 1 | https://github.com/NixOS/nixpkgs/blob/4bc1989e915f00021f69e6ea5c3e1bce42e85ee9/pkgs/top-level/emacs-packages.nix#L46-L51 | **auto-generated** from NONGNU repo in [nongnu-generated.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix)
269 | `emacsPackages.nongnuDevelPackages` | 1 | 1 | https://github.com/NixOS/nixpkgs/blob/4bc1989e915f00021f69e6ea5c3e1bce42e85ee9/pkgs/top-level/emacs-packages.nix#L39-L44 | **auto-generated** from devel NONGNU repo in [nongnu-devel-generated.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs/elisp-packages/nongnu-devel-generated.nix)
72 | `emacsPackages.manualPackages` | 1 | 0 | https://github.com/NixOS/nixpkgs/blob/4bc1989e915f00021f69e6ea5c3e1bce42e85ee9/pkgs/top-level/emacs-packages.nix#L60-L64 | small set of manually defined emacs packages
6558 | `emacsPackages`, ...
`emacs.pkgs`, `emacs-pgtk.pkgs`, `emacs-nox.pkgs`, `emacs-macport.pkgs`, `emacs-gtk.pkgs`, `emacs30.pkgs`, `emacs30-pgtk.pkgs`, `emacs30-nox.pkgs`, `emacs30-macport.pkgs`, `emacs30-gtk3.pkgs` | - | - | https://github.com/NixOS/nixpkgs/blob/88097c3e7404a3ac3969c7dff8ef0c5b5dda9362/pkgs/top-level/all-packages.nix#L10138-L10140 https://github.com/NixOS/nixpkgs/blob/885dfe39606cb048546c4b91421d6765ca9d2d36/pkgs/applications/editors/emacs/make-emacs.nix#L498 https://github.com/NixOS/nixpkgs/blob/885dfe39606cb048546c4b91421d6765ca9d2d36/pkgs/top-level/all-packages.nix#L10130-L10136 https://github.com/NixOS/nixpkgs/blob/4bc1989e915f00021f69e6ea5c3e1bce42e85ee9/pkgs/top-level/emacs-packages.nix#L89-L154  | merged attrset from `melpa` `melpaStable` `elpa` `elpaDevel` `nongnu` `nongnuDevel` and `manual` `emacsPackages`
4722 | `sbclPackages`, ...
`sbcl.pkgs`, `sbcl_2_5_9.pkgs`, `sbcl_2_5_10.pkgs`, `sbcl_2_4_6.pkgs`, `mkcl.pkgs`, `gcl.pkgs`, `ecl.pkgs`, `ecl_16_1_2.pkgs`, `cmucl_binary.pkgs`, `clisp.pkgs`, `clasp-common-lisp.pkgs`, `ccl.pkgs`, `abcl.pkgs` | 1 | 1 | https://github.com/NixOS/nixpkgs/blob/88097c3e7404a3ac3969c7dff8ef0c5b5dda9362/pkgs/top-level/all-packages.nix#L8305 https://github.com/NixOS/nixpkgs/blob/885dfe39606cb048546c4b91421d6765ca9d2d36/pkgs/development/lisp-modules/nix-cl.nix#L402 https://github.com/NixOS/nixpkgs/blob/885dfe39606cb048546c4b91421d6765ca9d2d36/pkgs/development/lisp-modules/nix-cl.nix#L318-L326 https://github.com/NixOS/nixpkgs/blob/283bca9648fc1afb01d3e4c3b5919251429da907/pkgs/development/lisp-modules/packages.nix#L69-L74 https://github.com/NixOS/nixpkgs/blob/283bca9648fc1afb01d3e4c3b5919251429da907/pkgs/development/lisp-modules/nix-cl.nix#L329-L336 https://github.com/NixOS/nixpkgs/blob/283bca9648fc1afb01d3e4c3b5919251429da907/pkgs/development/lisp-modules/ql.nix#L314-L319 | **auto-generated** [packages with `nix-quicklisp.lisp`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lisp-modules/imported.nix) with a few (~35) [additional packages sprinkled in](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lisp-modules/packages.nix)
4658 | `texlive` | 0 | 1 | https://github.com/NixOS/nixpkgs/blob/88097c3e7404a3ac3969c7dff8ef0c5b5dda9362/pkgs/top-level/all-packages.nix#L1824-L1825 https://github.com/NixOS/nixpkgs/blob/283bca9648fc1afb01d3e4c3b5919251429da907/pkgs/tools/typesetting/tex/texlive/default.nix#L601 https://github.com/NixOS/nixpkgs/blob/283bca9648fc1afb01d3e4c3b5919251429da907/pkgs/tools/typesetting/tex/texlive/default.nix#L270-L271 https://github.com/NixOS/nixpkgs/blob/283bca9648fc1afb01d3e4c3b5919251429da907/pkgs/tools/typesetting/tex/texlive/default.nix#L219-L236 https://github.com/NixOS/nixpkgs/blob/283bca9648fc1afb01d3e4c3b5919251429da907/pkgs/tools/typesetting/tex/texlive/default.nix#L178-L194 https://github.com/NixOS/nixpkgs/blob/283bca9648fc1afb01d3e4c3b5919251429da907/pkgs/tools/typesetting/tex/texlive/default.nix#L64-L97 https://github.com/NixOS/nixpkgs/blob/283bca9648fc1afb01d3e4c3b5919251429da907/pkgs/tools/typesetting/tex/texlive/default.nix#L60 | attrset of (attrset containing the key `pkgs` which is a list of packages),  mostly **auto-generated** packages through [tlpdb.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive/tlpdb.nix) with [overrides](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix)
4651 | `texlivePackages`, `texlive.pkgs` | 0 | 1 | https://github.com/NixOS/nixpkgs/blob/88097c3e7404a3ac3969c7dff8ef0c5b5dda9362/pkgs/top-level/all-packages.nix#L1838 https://github.com/NixOS/nixpkgs/blob/283bca9648fc1afb01d3e4c3b5919251429da907/pkgs/tools/typesetting/tex/texlive/default.nix#L603 https://github.com/NixOS/nixpkgs/blob/283bca9648fc1afb01d3e4c3b5919251429da907/pkgs/tools/typesetting/tex/texlive/default.nix#L178-L194 https://github.com/NixOS/nixpkgs/blob/283bca9648fc1afb01d3e4c3b5919251429da907/pkgs/tools/typesetting/tex/texlive/default.nix#L64-L97 https://github.com/NixOS/nixpkgs/blob/283bca9648fc1afb01d3e4c3b5919251429da907/pkgs/tools/typesetting/tex/texlive/default.nix#L60 | for some reason not all attributes of `texlive.pkgs` are derivations. `texlivePackages` fixes this. I'm unsure what the connection between the derivation list `texlive.<name>.pkgs` and the derivation `texlivePackages.<name>` is.
4218 | `typstPackages`, `typst.pkgs` | 0 | 1 | https://github.com/NixOS/nixpkgs/blob/88097c3e7404a3ac3969c7dff8ef0c5b5dda9362/pkgs/top-level/all-packages.nix#L11599 https://github.com/NixOS/nixpkgs/blob/e441ad3ce14fc4bdb77a428de2728eb12f853fcf/pkgs/by-name/ty/typst/package.nix#L73 https://github.com/NixOS/nixpkgs/blob/e441ad3ce14fc4bdb77a428de2728eb12f853fcf/pkgs/by-name/ty/typst/typst-packages.nix#L31-L68 | **auto-generated** packages through [typst-packages-from-universe.toml](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ty/typst/typst-packages-from-universe.toml)
1930 | `perlPackages`,...
`perl5Packages`, `perlPackages.perlPackages`, `perl5Packages.perlPackages`, `perl.pkgs`, `perl5.pkgs` | | | https://github.com/NixOS/nixpkgs/blob/88097c3e7404a3ac3969c7dff8ef0c5b5dda9362/pkgs/top-level/all-packages.nix#L8315 https://github.com/NixOS/nixpkgs/blob/88097c3e7404a3ac3969c7dff8ef0c5b5dda9362/pkgs/top-level/all-packages.nix#L8312 https://github.com/NixOS/nixpkgs/blob/88097c3e7404a3ac3969c7dff8ef0c5b5dda9362/pkgs/top-level/perl-packages.nix#L38 https://github.com/NixOS/nixpkgs/blob/a2afac3f36e986c4c08495361ee8571e808fd13c/pkgs/development/interpreters/perl/default.nix#L61 https://github.com/NixOS/nixpkgs/blob/a2afac3f36e986c4c08495361ee8571e808fd13c/pkgs/development/interpreters/perl/default.nix#L19-L53  | lots of packages inlined in [perl-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/perl-packages.nix), a few packages in separate files in [development/perl-modules](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/perl-modules)
1918 | `vimPlugins` | 0 | 1 | https://github.com/NixOS/nixpkgs/blob/88097c3e7404a3ac3969c7dff8ef0c5b5dda9362/pkgs/top-level/all-packages.nix#L13270 https://github.com/NixOS/nixpkgs/blob/26c17fde9c09cacaab710fd1f54c6ee2e601be62/pkgs/applications/editors/vim/plugins/default.nix#L64-L74 | **auto-generated** packages in [generated.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/generated.nix) with a comparatively small (~130) amount of packages from other packges sets like `luaPackges`, `nodePackges` or the top-level overlayed.
1164 | `ocamlPackages`, ...
`ocamlPackages_latest`, `ocaml-ng.ocamlPackages_latest`, `ocaml-ng.ocamlPackages_5_4`, `ocaml-ng.ocamlPackages_5_3`, `ocaml-ng.ocamlPackages_5_2`, `ocaml-ng.ocamlPackages_5_1`, `ocaml-ng.ocamlPackages`, `ocaml-ng.ocamlPackages_5_0`, `ocaml-ng.ocamlPackages_4_14_unsafe_string`, `ocaml-ng.ocamlPackages_4_14`, `ocaml-ng.ocamlPackages_4_13`, `ocaml-ng.ocamlPackages_4_12`, `ocaml-ng.ocamlPackages_4_11`, `ocaml-ng.ocamlPackages_4_10`, `ocaml-ng.ocamlPackages_4_09` | 1 | 0 | https://github.com/NixOS/nixpkgs/blob/26c17fde9c09cacaab710fd1f54c6ee2e601be62/pkgs/top-level/all-packages.nix#L4710-L4711 https://github.com/NixOS/nixpkgs/blob/26c17fde9c09cacaab710fd1f54c6ee2e601be62/pkgs/top-level/ocaml-packages.nix#L2333-L2369 https://github.com/NixOS/nixpkgs/blob/26c17fde9c09cacaab710fd1f54c6ee2e601be62/pkgs/top-level/ocaml-packages.nix#L11-L19 | packages mostly in [development/ocaml-modules](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/ocaml-modules) called in [ocaml-packges.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/ocaml-packages.nix)
178 | `ocamlPackages.janeStreet`, `ocamlPackages_latest.janeStreet` | 1 | ? |  https://github.com/NixOS/nixpkgs/blob/e51109271e07768c8559731369454eb77831e9d9/pkgs/top-level/ocaml-packages.nix#L918-L976  | depending on the ocaml version one of `development/ocaml-modules/janestreet/0.{12,14,15,16,17}.nix`, all derivations there are inlined
550 - 896 | `gnome{38,4{0,1,2,3,4,5,6,7,8,9}}Extensions` | 1 | 1 | https://github.com/NixOS/nixpkgs/blob/2b10a50ae3da5b008025eefa9a440d95559bccde/pkgs/top-level/all-packages.nix#L12118-L12131 https://github.com/NixOS/nixpkgs/blob/2b10a50ae3da5b008025eefa9a440d95559bccde/pkgs/desktops/gnome/extensions/default.nix#L36-L42 https://github.com/NixOS/nixpkgs/blob/2b10a50ae3da5b008025eefa9a440d95559bccde/pkgs/desktops/gnome/extensions/default.nix#L9-L10 | **auto-generated** packges based on [extensions.json](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/extensions/extensions.json) with a few manual packages sprinkled in [manuallyPackaged.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/extensions/manuallyPackaged.nix)
960 | `gnomeExtensions` | - | - | https://github.com/NixOS/nixpkgs/blob/2b10a50ae3da5b008025eefa9a440d95559bccde/pkgs/top-level/all-packages.nix#L12118-L12119 https://github.com/NixOS/nixpkgs/blob/2b10a50ae3da5b008025eefa9a440d95559bccde/pkgs/desktops/gnome/extensions/default.nix#L82 | merged attrs of the last 3 gnomeExtensions versions
385 | `vscode-extensions` | 0 | 1 | https://github.com/NixOS/nixpkgs/blob/53a44baad63b2ffc361cb439c606f7f0009459ae/pkgs/top-level/all-packages.nix#L11482 | attr of attrs of packages, mostly defined inline in the [default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/default.nix), some (~120) in separate files in [applications/editors/vscode/extensions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions)
882 | `vscode-extensions.*` | - | - | - | see above
7-12 | `chickenPackages_5`, `chickenPackages`, `chickenPackages_4`, `chickenPackages_4.pkgs` | 1 | - | https://github.com/NixOS/nixpkgs/blob/53a44baad63b2ffc361cb439c606f7f0009459ae/pkgs/top-level/all-packages.nix#L3854-L3856 | contains `chicken`, `egg2nix` a few functions and the actual package set `chickenEggs`
611 | `chickenPackages_5.chickenEggs`, `chickenPackages.chickenEggs` | 1 | 1 | https://github.com/NixOS/nixpkgs/blob/af8996d03dba0a3ce2abbd618df969fefefacc96/pkgs/development/compilers/chicken/5/default.nix#L34-L86 | **auto-generated** from [deps.toml](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/chicken/5/deps.toml)
14 | `chickenPackages_4.chickenEggs` | 1 | 1 | https://github.com/NixOS/nixpkgs/blob/ce8521987ca167988afe52d94e5dbd80cb5bd767/pkgs/development/compilers/chicken/4/default.nix#L18 | 9 inline derivations in [eggs.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/chicken/4/eggs.nix)
537 | `kdePackages` | 0 | 0 | https://github.com/NixOS/nixpkgs/blob/ce8521987ca167988afe52d94e5dbd80cb5bd767/pkgs/top-level/all-packages.nix#L360 https://github.com/NixOS/nixpkgs/blob/ce8521987ca167988afe52d94e5dbd80cb5bd767/pkgs/kde/default.nix#L103-L106 https://github.com/NixOS/nixpkgs/blob/ce8521987ca167988afe52d94e5dbd80cb5bd767/pkgs/kde/default.nix#L15-L101 | packages in separate files in [pkgs/kde](https://github.com/NixOS/nixpkgs/tree/master/pkgs/kde) somewhat categorized. Inherits the entire `qt6Packges` package set.
391 | `kdePackages.sources` | 0 | 1 | https://github.com/NixOS/nixpkgs/blob/b4ebfb3c3c6d3f46e202bd0507345299c0cc8469/pkgs/kde/default.nix#L28-L39 | generated sources for `kdePackages`
249, 72, 70 | `kdePackages.gear`, `kdePackages.frameworks`, `kdePackages.plasma` | 0 | 0 | - | sub package sets of `kdePackages`, included in `kdePackages`.
104 | `qt6Packages` | 0 | 0 | https://github.com/NixOS/nixpkgs/blob/ce8521987ca167988afe52d94e5dbd80cb5bd767/pkgs/top-level/all-packages.nix#L7549-L7562 | packages all over the place, called from [top-level/qt6-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/qt6-packages.nix). Inherits the entire `qt6` package set. Some overlaps with `libsForQt5`
52 | `qt6`, `python3*Packages.qt6` | 0  | 0 | https://github.com/NixOS/nixpkgs/blob/ce8521987ca167988afe52d94e5dbd80cb5bd767/pkgs/top-level/all-packages.nix#L7547 |  packages in separate files in [development/libraries/qt-6/](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-6/) called from the [default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-6/default.nix)
423 | `rubyPackages`,...
`rubyPackages_4_0`, `rubyPackages_3_4`, `rubyPackages_3_3`, `ruby.gems`, `ruby_4_0.gems`, `ruby_3_4.gems`, `ruby_3_3.gems` | 1 | 1 | https://github.com/NixOS/nixpkgs/blob/4c2d893141e224ab8b6d27e4aeb5c3876a58b6a4/pkgs/top-level/all-packages.nix#L5401-L5405 https://github.com/NixOS/nixpkgs/blob/4c2d893141e224ab8b6d27e4aeb5c3876a58b6a4/pkgs/development/interpreters/ruby/default.nix#L369-L384 https://github.com/NixOS/nixpkgs/blob/4c2d893141e224ab8b6d27e4aeb5c3876a58b6a4/pkgs/development/ruby-modules/with-packages/default.nix#L47 | **auto-generated** packages from [top-level/ruby-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/ruby-packages.nix)
369 | `akkuPackages` | 0 | 1 | https://github.com/NixOS/nixpkgs/blob/4c2d893141e224ab8b6d27e4aeb5c3876a58b6a4/pkgs/top-level/all-packages.nix#L973-L976 https://github.com/NixOS/nixpkgs/blob/09a8aca477059dffa41759eb60332ad2b0a964cd/pkgs/tools/package-management/akku/default.nix#L10-L93 | **auto-generated** from [deps.toml](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/package-management/akku/deps.toml)
329 | `vimPlugins.nvim-treesitter-legacy-parsers` | 0 | 1 | https://github.com/NixOS/nixpkgs/blob/09a8aca477059dffa41759eb60332ad2b0a964cd/pkgs/applications/editors/vim/plugins/default.nix#L34-L44 https://github.com/NixOS/nixpkgs/blob/09a8aca477059dffa41759eb60332ad2b0a964cd/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-legacy-parsers/default.nix#L5 https://github.com/NixOS/nixpkgs/blob/09a8aca477059dffa41759eb60332ad2b0a964cd/pkgs/applications/editors/vim/plugins/nvim-treesitter-legacy/overrides.nix#L81 https://github.com/NixOS/nixpkgs/blob/09a8aca477059dffa41759eb60332ad2b0a964cd/pkgs/applications/editors/vim/plugins/nvim-treesitter-legacy/overrides.nix#L21-L29 | **auto-generated** package set in [vim/plugins/nvim-treesitter-legacy/generated.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/nvim-treesitter-legacy/generated.nix)
328 | `vimPlugins.nvim-treesitter-parsers` | 0 | 1 | see above https://github.com/NixOS/nixpkgs/blob/09a8aca477059dffa41759eb60332ad2b0a964cd/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-parsers/default.nix#L5 https://github.com/NixOS/nixpkgs/blob/09a8aca477059dffa41759eb60332ad2b0a964cd/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix#L139 https://github.com/NixOS/nixpkgs/blob/09a8aca477059dffa41759eb60332ad2b0a964cd/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix#L44-L93 | **auto-generated** package set in [vim/plugins/nvim-treesitter/generated.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix)
14 | `luaInterpreters` | 0 | 0 | https://github.com/NixOS/nixpkgs/blob/0d9bcf8fec2f83dd29799e0201f5b31f130bd50d/pkgs/top-level/all-packages.nix#L5170 | set of different lua versions definde in [development/interpreters/lua-5/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/lua-5/default.nix)
204 | `luaPackages`, ...
`luajitPackages`, `lua55Packages`, `lua54Packages`, `lua53Packages`, `lua52Packages`, `lua51Packages`, `luaPackages.luaPackages`, `luajitPackages.luaPackages`, `lua55Packages.luaPackages`, `lua54Packages.luaPackages`, `lua53Packages.luaPackages`, `lua52Packages.luaPackages`, `lua51Packages.luaPackages`, `lua.pkgs`, `luajit.pkgs`, `luajit_openresty.pkgs`, `luajit_2_1.pkgs`, `luajit_2_0.pkgs`, `lua5.pkgs`, `lua5_4.pkgs`, `lua5_4_compat.pkgs`, `lua5_3.pkgs`, `lua5_3_compat.pkgs`, `lua5_2.pkgs`, `lua5_2_compat.pkgs`, `lua5_1.pkgs` | 1 | 1 | https://github.com/NixOS/nixpkgs/blob/6299106de72b82e0c5c71ff6b54bfc680d3a3a65/pkgs/top-level/all-packages.nix#L5196 https://github.com/NixOS/nixpkgs/blob/f2e835f2abecd3c90f86b1f5d8b3706971533c00/pkgs/top-level/lua-packages.nix#L39-L40 https://github.com/NixOS/nixpkgs/blob/6299106de72b82e0c5c71ff6b54bfc680d3a3a65/pkgs/top-level/all-packages.nix#L5189-L5194 https://github.com/NixOS/nixpkgs/blob/0d9bcf8fec2f83dd29799e0201f5b31f130bd50d/pkgs/development/interpreters/lua-5/default.nix#L86 https://github.com/NixOS/nixpkgs/blob/0d9bcf8fec2f83dd29799e0201f5b31f130bd50d/pkgs/development/interpreters/lua-5/default.nix#L28-L72 | ~15 packages in [top-level/lua-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/lua-packages.nix), ~160 **auto-generated** packges in [development/lua-modules/generated-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lua-modules/generated-packages.nix), ~80 of them overridden in [development/lua-modules/overrides.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lua-modules/overrides.nix), all other attributes are functions and package set internals.
20 | `luaPackages.luaLib`, `luajitPackages.luaLib`, `lua55Packages.luaLib`, `lua54Packages.luaLib`, `lua53Packages.luaLib`, `lua52Packages.luaLib`, `lua51Packages.luaLib` | 1 | 0 | https://github.com/NixOS/nixpkgs/blob/f2e835f2abecd3c90f86b1f5d8b3706971533c00/pkgs/top-level/lua-packages.nix#L42-L43 https://github.com/NixOS/nixpkgs/blob/f2e835f2abecd3c90f86b1f5d8b3706971533c00/pkgs/top-level/lua-packages.nix#L28 | some values and functions for dealing with `luaPackages` in [development/lua-modules/lib.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lua-modules/lib.nix)
192 | `freebsd` | 0 | 0 | https://github.com/NixOS/nixpkgs/blob/2e27f7657a8876ca3dc322921fd192ef4e180209/pkgs/top-level/all-packages.nix#L13149 https://github.com/NixOS/nixpkgs/blob/6d5110814fd43bab1c9d2f143c4828dc63e52d45/pkgs/os-specific/bsd/freebsd/default.nix#L30-L51  | packages in [os-specific/bsd/freebsd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/bsd/freebsd) some auto-called with `lib.packagesFromDirectoryRecursive`
109 | `openbsd` | 0 | 0 | https://github.com/NixOS/nixpkgs/blob/2e27f7657a8876ca3dc322921fd192ef4e180209/pkgs/top-level/all-packages.nix#L13153 https://github.com/NixOS/nixpkgs/blob/6d5110814fd43bab1c9d2f143c4828dc63e52d45/pkgs/os-specific/bsd/openbsd/default.nix#L9-L22 | packages in [os-specific/bsd/openbsd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/bsd/openbsd) some auto-called with `lib.packagesFromDirectoryRecursive`
63 | `netbsd` | 0 | 0 | https://github.com/NixOS/nixpkgs/blob/2e27f7657a8876ca3dc322921fd192ef4e180209/pkgs/top-level/all-packages.nix#L13151 https://github.com/NixOS/nixpkgs/blob/6d5110814fd43bab1c9d2f143c4828dc63e52d45/pkgs/os-specific/bsd/netbsd/default.nix#L10-L23 | packages in [os-specific/bsd/netbsd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/bsd/netbsd) some auto-called with `lib.packagesFromDirectoryRecursive`
14 | `windows` | 0 | 0 | https://github.com/NixOS/nixpkgs/blob/2e27f7657a8876ca3dc322921fd192ef4e180209/pkgs/top-level/all-packages.nix#L9459 https://github.com/NixOS/nixpkgs/blob/6d5110814fd43bab1c9d2f143c4828dc63e52d45/pkgs/os-specific/windows/default.nix#L15-L61 | packages in [os-specific/windows](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/windows)
10 | `cygwin` | 0 | 0 | https://github.com/NixOS/nixpkgs/blob/2e27f7657a8876ca3dc322921fd192ef4e180209/pkgs/top-level/all-packages.nix#L9461 https://github.com/NixOS/nixpkgs/blob/6d5110814fd43bab1c9d2f143c4828dc63e52d45/pkgs/os-specific/cygwin/default.nix#L6-L25 | packages in [os-specific/cygwin](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/cygwin)
188 | `libsForQt5`, `plasma5Packages` | 0 | 0 | https://github.com/NixOS/nixpkgs/blob/ad6fd4c327f818959fb7aa0a7a3664d8164d694c/pkgs/top-level/all-packages.nix#L7522-L7536 | packages called from [top-level/qt5-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/qt5-packages.nix) , some overlaps with `qt6Packages`
188 | `azure-cli-extensions`, `azure-cli.extensions` | 0 | 1 | https://github.com/NixOS/nixpkgs/blob/3fc7e205cb115e12cd7a9ac2f714c4ee85c3c6fa/pkgs/top-level/all-packages.nix#L1384 https://github.com/NixOS/nixpkgs/blob/8dbbe5fedb9b24432e7aa193fb959a793c47cd4a/pkgs/by-name/az/azure-cli/package.nix#L114-L121   |  generated from [extensions-generated.json](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/az/azure-cli/extensions-generated.json) plus ~20 packages from [extensions-manual.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/az/azure-cli/extensions-manual.nix)
16 | `linuxKernel` | - | - | https://github.com/NixOS/nixpkgs/blob/79faf5ae0424fe8cd1d07064a513667e6b6ae65a/pkgs/top-level/all-packages.nix#L9079 | attrset containing the package sets `kernels` `kernelPatches` and `{rpiP,rtP,vanillaP,p}ackages.*` and a few functions like `buildLinux` `customPackages` or `packagesFor`
7 | `linuxKernel.kernelPatches`, `kernelPatches` | | | | contains a few kernel patches and additional information for them, TODO investigate further
29 | `linuxKernel.kernels` | | | | contains the 20 different kernel versions in nixpkgs
173 | `linuxPackages`
, `linuxPackages_zen`, `linuxPackages_xanmod_stable`, `linuxPackages_xanmod_latest`, `linuxPackages_xanmod`, `linuxPackages_lqx`, `linuxPackages_latest`, `linuxKernel.packages.linux_zen`, `linuxKernel.packages.linux_xanmod_stable`, `linuxKernel.packages.linux_xanmod_latest`, `linuxKernel.packages.linux_xanmod`, `linuxKernel.packages.linux_lqx`, `linuxKernel.packages.linux_hardened`, `linuxKernel.packages.linux_6_6`, `linuxKernel.packages.linux_6_18`, `linuxKernel.packages.linux_6_12_hardened`, `linuxKernel.packages.linux_6_12`, `linuxKernel.packages.linux_6_1`, `linuxKernel.packages.linux_5_15`, `linuxKernel.packages.linux_5_10` | 1 |
172 | `terraform-providers`
172 | `linuxPackages_testing`
172 | `linuxPackages-rt_latest`
172 | `linuxPackages-rt`
172 | `linuxKernel.packages.linux_testing`
172 | `linuxKernel.packages.linux_rt_6_6`
172 | `linuxKernel.packages.linux_rt_6_1`
172 | `linuxKernel.packages.linux_rt_5_15`
172 | `linuxKernel.packages.linux_rt_5_10`
172 | `linuxKernel.packages.linux_rpi4`
172 | `linuxKernel.packages.linux_rpi3`
172 | `linuxKernel.packages.linux_rpi2`
172 | `linuxKernel.packages.linux_rpi1`
171 | `defaultPkgConfigPackages`
170 | `coqPackages.coqPackages`
167 | `terraform-providers.actualProviders`
132 | `tree-sitter-grammars`
129 | `python314Packages.tree-sitter-grammars`
129 | `python313Packages.tree-sitter-grammars`
126 | `hunspellDicts`
126 | `coqPackages_8_18`
125 | `coqPackages_8_16`
124 | `nltk-data`
124 | `coqPackages_8_17`
122 | `coqPackages_8_19`
121 | `coqPackages_8_15`
120 | `coqPackages_8_14`
119 | `darwin`
115 | `coqPackages_8_20`
113 | `defaultGemConfig`
112 | `phpExtensions`
112 | `php84Extensions`
112 | `php83Extensions`
112 | `php82Extensions`
112 | `libretro`
105 | `coqPackages_8_12`
100 | `kodiPackages`
98 | `rocmPackages`
97 | `cudaPackages`
97 | `coqPackages_8_13`
97 | `coqPackages_8_11`
97 | `coqPackages`
96 | `cudaPackages_13_0`
96 | `cudaPackages_13`
96 | `cudaPackages_12_9`
96 | `cudaPackages_12_8`
96 | `cudaPackages_12_6`
96 | `cudaPackages_12`
96 | `coqPackages_9_0`
94 | `aspellDicts`
92 | `pantheon`
92 | `idrisPackages`
92 | `coqPackages_9_1`
86 | `python314Packages.spacy-models`
86 | `python313Packages.spacy-models`
85 | `pkgsCross`
83 | `hyphenDicts`
83 | `haskell.lib`
80 | `home-assistant-custom-components`
80 | `androidenv.androidPkgs.all.packages.build-tools`
77 | `rocmPackages.gfx942`
77 | `rocmPackages.gfx90a`
77 | `rocmPackages.gfx908`
77 | `rocmPackages.gfx906`
77 | `rocmPackages.gfx900`
77 | `rocmPackages.gfx9`
77 | `rocmPackages.gfx1201`
77 | `rocmPackages.gfx1200`
77 | `rocmPackages.gfx12`
77 | `rocmPackages.gfx1151`
77 | `rocmPackages.gfx1150`
77 | `rocmPackages.gfx1102`
77 | `rocmPackages.gfx1101`
77 | `rocmPackages.gfx1100`
77 | `rocmPackages.gfx11`
77 | `rocmPackages.gfx1030`
77 | `rocmPackages.gfx1010`
77 | `rocmPackages.gfx10`
76 | `coqPackages_8_10`
75 | `octavePackages`
74 | `postgresqlPackages`
74 | `postgresql18Packages`
74 | `postgresql17Packages`
74 | `postgresql16Packages`
74 | `postgresql15Packages`
74 | `postgresql14Packages`
73 | `nerd-fonts`
70 | `dotnetCorePackages`
66 | `coqPackages_8_9`
65 | `coqPackages_8_8`
65 | `androidenv.androidPkgs.all.packages.ndk`
63 | `tmuxPlugins`
62 | `defaultCrateOverrides`
61 | `plasma5Packages.kdeFrameworks`
61 | `libsForQt5.kdeFrameworks`
58 | `qt5`
58 | `plasma5Packages.qt5`
58 | `libsForQt5.qt5`
58 | `coqPackages_8_7`
57 | `mpvScripts`
57 | `mate`
57 | `lomiri`
55 | `obs-studio-plugins`
55 | `indi-3rdparty`
53 | `nginxModules`
51 | `llvmPackages_22`
51 | `llvmPackages_21`
51 | `llvmPackages_20`
51 | `llvmPackages`
49 | `writers`
49 | `nixVersions.nixComponents_2_31`
49 | `fishPlugins`
47 | `yaziPlugins`
47 | `wordpressPackages.plugins`
47 | `nixVersions.nixComponents_git`
47 | `nixVersions.nixComponents_2_33`
47 | `nixVersions.nixComponents_2_32`
47 | `nixVersions.nixComponents_2_30`
47 | `maple-mono`
47 | `lxqt`
47 | `llvmPackages_19`
47 | `androidenv.androidPkgs.all.packages.platforms`
46 | `qt5.srcs`
46 | `plasma5Packages.srcs`
46 | `plasma5Packages.qt5.srcs`
46 | `llvmPackages_18`
46 | `libsForQt5.srcs`
46 | `libsForQt5.qt5.srcs`
45 | `optifinePackages`
40 | `nixos-artwork.wallpapers`
39 | `grafanaPlugins`
36 | `tclPackages`
36 | `beamPackages`
36 | `beamMinimalPackages`
36 | `beamMinimal28Packages`
36 | `beamMinimal27Packages`
36 | `beamMinimal26Packages`
36 | `beam28Packages`
36 | `beam27Packages`
36 | `beam26Packages`
36 | `androidenv.androidPkgs.all.extras`
35 | `unixtools`
35 | `beamMinimal28Packages.beamPackages`
35 | `beamMinimal27Packages.beamPackages`
35 | `beamMinimal26Packages.beamPackages`
35 | `beam28Packages.beamPackages`
35 | `beam27Packages.beamPackages`
35 | `beam26Packages.beamPackages`
35 | `azure-sdk-for-cpp`
35 | `androidenv.androidPkgs.all.system-images`
34 | `vmTools`
34 | `kakounePlugins`
34 | `home-assistant-custom-lovelace-modules`
33 | `translatelocally-models`
31 | `config`
31 | `androidenv.androidPkgs.all.packages.emulator`
30 | `skawarePackages`
30 | `mopidyPackages`
30 | `eclipses.plugins`
29 | `platforms`
29 | `ocamlPackages.reason-native`
29 | `ocamlPackages_latest.reason-native`
29 | `gnatPackages`
29 | `gnat15Packages`
29 | `gnat14Packages`
29 | `gnat13Packages`
29 | `elmPackages`
27 | `CuboCore`
26 | `rocqPackages.rocqPackages`
26 | `papermcServers`
26 | `gccNGPackages_15`
26 | `androidenv.androidPkgs.all.packages.ndk-bundle`
25 | `rocqPackages`
25 | `pidginPackages`
25 | `dockerTools`
25 | `astal`
25 | `androidenv.androidPkgs.all.packages.sources`
24 | `skkDictionaries`
24 | `rocqPackages_9_1`
24 | `rocqPackages_9_0`
24 | `linphonePackages`
23 | `linuxKernel.packages`
23 | `gst_all_1`
23 | `graylogPlugins`
23 | `dotnetPackages`
23 | `apacheHttpdPackages_2_4`
23 | `apacheHttpdPackages`
23 | `androidenv.androidPkgs.all.addons`
22 | `pidginPackages.pidginPackages`
22 | `minecraftServers`
22 | `gerbil-support`
22 | `gawkextlib`
22 | `androidenv.androidPkgs.all.packages.cmdline-tools`
22 | `agdaPackages`
21 | `vdrPlugins`
21 | `lixPackageSets.stable`
21 | `lixPackageSets.lix_2_94`
21 | `lixPackageSets.lix_2_93`
21 | `lixPackageSets.latest`
21 | `lixPackageSets.git`
21 | `ghidra-extensions`
21 | `formats`
20 | `ue4demos`
20 | `jetbrains`
20 | `ibus-engines`
20 | `haskell.compiler`
20 | `dwarf-fortress-packages.themes`
19 | `weechatScripts`
19 | `testers`
19 | `openlilylib-fonts`
19 | `nushellPlugins`
19 | `linuxPackages_zen.nvidiaPackages`
19 | `linuxPackages_xanmod_stable.nvidiaPackages`
19 | `linuxPackages_xanmod.nvidiaPackages`
19 | `linuxPackages_xanmod_latest.nvidiaPackages`
19 | `linuxPackages.nvidiaPackages`
19 | `linuxPackages_lqx.nvidiaPackages`
19 | `linuxPackages_latest.nvidiaPackages`
19 | `linuxKernel.packages.linux_zen.nvidiaPackages`
19 | `linuxKernel.packages.linux_xanmod_stable.nvidiaPackages`
19 | `linuxKernel.packages.linux_xanmod.nvidiaPackages`
19 | `linuxKernel.packages.linux_xanmod_latest.nvidiaPackages`
19 | `linuxKernel.packages.linux_lqx.nvidiaPackages`
19 | `linuxKernel.packages.linux_hardened.nvidiaPackages`
19 | `linuxKernel.packages.linux_6_6.nvidiaPackages`
19 | `linuxKernel.packages.linux_6_1.nvidiaPackages`
19 | `linuxKernel.packages.linux_6_18.nvidiaPackages`
19 | `linuxKernel.packages.linux_6_12.nvidiaPackages`
19 | `linuxKernel.packages.linux_6_12_hardened.nvidiaPackages`
19 | `linuxKernel.packages.linux_5_15.nvidiaPackages`
19 | `linuxKernel.packages.linux_5_10.nvidiaPackages`
19 | `hyprlandPlugins`
19 | `haskell.packages`
19 | `dwarf-fortress-packages`
19 | `dprint-plugins`
19 | `dictdDBs`
19 | `cmdpack`
19 | `androidenv.androidPkgs`
18 | `wineWowPackages`
18 | `wineWow64Packages`
18 | `winePackages`
18 | `wine64Packages`
18 | `stdenvAdapters`
18 | `nixVersions`
18 | `lohit-fonts`
18 | `graalvmPackages`
18 | `gimpPlugins`
18 | `gimp2Plugins`
18 | `androidenv.androidPkgs.all.packages.cmake`
17 | `swiftPackages`
17 | `rustPlatform`
17 | `pulumiPackages`
17 | `phpPackages`
17 | `php84Packages`
17 | `php83Packages`
17 | `php82Packages`
17 | `ocaml-ng`
17 | `gaugePlugins`
17 | `dotnetCorePackages.dotnet_8.packages`
16 | `yarn2nix-moretea`
16 | `wordpressPackages`
16 | `pythonInterpreters`
16 | `openmodelica`
16 | `nix-gitignore`
16 | `haskell.compiler.native-bignum`
16 | `eclipses`
15 | `zathuraPkgs`
15 | `yarn-berry_4-fetcher`
15 | `yarn-berry_3-fetcher`
15 | `nagiosPlugins`
15 | `javaPackages.compiler`
15 | `icu-versions`
15 | `enlightenment`
15 | `dockapps`
15 | `dhallPackages`
15 | `ankiAddons`
14 | `vimUtils`
14 | `texFunctions`
14 | `rustPackages_1_92`
14 | `rustPackages`
14 | `rocmPackages.llvm`
14 | `releaseTools`
14 | `pianoteq`
14 | `openraPackages_2019.mods`
14 | `emiluaPlugins`
14 | `cudaPackages.manifests`
14 | `buildbotPackages`
14 | `androidenv.androidPkgs.all.packages`
13 | `reposilitePlugins`
13 | `mailmanPackages`
13 | `iosevka-comfy`
13 | `hareThirdParty`
13 | `factorPackages-0_99`
13 | `factorPackages-0_101`
13 | `factorPackages-0_100`
13 | `factorPackages`
13 | `elasticsearchPlugins`
13 | `dotnetCorePackages.dotnet_10.packages`
13 | `cudaPackages.flags`
13 | `bat-extras`
13 | `arm-trusted-firmware`
12 | `zncModules`
12 | `vscode-utils`
12 | `open-music-kontrollers`
12 | `nimOverrides`
12 | `lumina`
12 | `lixPackageSets`
12 | `kubernetes-helmPlugins`
12 | `hunspellDictsChromium`
12 | `haxePackages`
12 | `gnuradioPackages`
12 | `gerbilPackages-unstable`
12 | `dotnetCorePackages.dotnet_9.packages`
11 | `wordpressPackages.themes`
11 | `rust_1_92`
11 | `rust`
11 | `neovimUtils`
11 | `magnetophonDSP`
11 | `javaPackages.compiler.temurin-bin`
11 | `gnome`
11 | `freshrss-extensions`
11 | `freshBootstrapTools`
11 | `cataclysmDDA`
11 | `bitscope`
11 | `arrayUtilities`
10 | `zabbix74`
10 | `zabbix72`
10 | `zabbix70`
10 | `zabbix60`
10 | `zabbix`
10 | `wayfirePlugins`
10 | `rxvt-unicode-plugins`
10 | `roundcubePlugins`
10 | `nvtopPackages`
10 | `nvidiaCtkPackages`
10 | `nextcloud32Packages`
10 | `nextcloud31Packages`
10 | `mpvScripts.mpv-image-viewer`
10 | `matrix-synapse-plugins`
10 | `flutterPackages-source`
10 | `flutterPackages-bin`
10 | `flutterPackages`
10 | `fedora-backgrounds`
10 | `buildRustCrateHelpers`
10 | `buildbot-plugins`
10 | `buildbotPackages.buildbot-plugins`
10 | `appimageTools`
10 | `androidenv`
9 | `yosys-symbiflow`
9 | `tex-gyre`
9 | `passExtensions`
9 | `octodns-providers`
9 | `nixDependencies`
9 | `jsonSchemaCatalogs`
9 | `javaPackages.compiler.semeru-bin`
9 | `dotnetCorePackages.dotnet_9`
9 | `dotnetCorePackages.dotnet_8`
9 | `dotnetCorePackages.dotnet_10`
9 | `coreboot-toolchain`
9 | `androidenv.androidPkgs.cmdline-tools-package`
8 | `valeStyles`
8 | `pythonManylinuxPackages`
8 | `pythonDocs`
8 | `mpvScripts.eisa01`
8 | `minimal-bootstrap-sources`
8 | `idris2Packages`
8 | `haskell`
8 | `gradle-packages`
8 | `driversi686Linux`
8 | `dotnetCorePackages.dotnet_9.stage0`
8 | `dotnetCorePackages.dotnet_8.stage0`
8 | `dotnetCorePackages.dotnet_10.stage0`
8 | `deadbeefPlugins`
8 | `cudaPackages.tests`
8 | `cbqn-bootstrap`
7 | `xfce`
7 | `wordpressPackages.languages`
7 | `varnish60Packages`
7 | `unixODBCDrivers`
7 | `thunderbirdPackages`
7 | `sourceAndTags`
7 | `seaborn-data`
7 | `python314Packages.wasmerPackages`
7 | `python313Packages.wasmerPackages`
7 | `opentelemetry-collector-releases`
7 | `nixops_unstablePlugins`
7 | `nginxModules.lua`
7 | `multitran`
7 | `mpvScripts.occivink`
7 | `mpvScripts.builtins`
7 | `javaPackages`
7 | `inkscape-extensions`
7 | `godotPackages_4_5`
7 | `godotPackages_4_4`
7 | `godotPackages_4_3`
7 | `godotPackages_4`
7 | `godotPackages`
7 | `gambit-support`
7 | `emscriptenPackages`
7 | `dartHooks`
7 | `_cuda`
7 | `aroccPackages`
7 | `androidStudioPackages`
7 | `androidenv.androidPkgs.all.system-images.v33`
7 | `androidenv.androidPkgs.all.system-images.v30`
7 | `androidenv.androidPkgs.all.system-images.v28`
7 | `androidenv.androidPkgs.all.packages.skiaparser`
6 | `zigPackages`
6 | `szurubooru`
6 | `sweethome3d`
6 | `steampipePackages`
6 | `scx`
6 | `poetryPlugins`
6 | `opensshPackages`
6 | `octave-kernel`
6 | `npmHooks`
6 | `nginxModules.njs`
6 | `llvmPackages.lldbPlugins`
6 | `llvmPackages_22.lldbPlugins`
6 | `llvmPackages_21.lldbPlugins`
6 | `llvmPackages_20.lldbPlugins`
6 | `llvmPackages_19.lldbPlugins`
6 | `llvmPackages_18.lldbPlugins`
6 | `linuxKernel.vanillaPackages`
6 | `intel-oneapi`
6 | `icingaweb2Modules`
6 | `hspellDicts`
6 | `electron-source`
6 | `dictdDBs.mueller_enru_names`
6 | `dictdDBs.mueller_enru_geo`
6 | `dictdDBs.mueller_enru_dict`
6 | `dictdDBs.mueller_enru_base`
6 | `dictdDBs.mueller_enru_abbr`
6 | `darwin.iosSdkPkgs`
6 | `coolercontrol`
6 | `beam_minimal`
6 | `beam`
6 | `azure-sdk-for-cpp.meta`
6 | `androidenv.androidPkgs.all.system-images.v36`
6 | `androidenv.androidPkgs.all.system-images.v35`
6 | `androidenv.androidPkgs.all.system-images.v34`
6 | `androidenv.androidPkgs.all.system-images.v29`
6 | `androidenv.androidPkgs.all.system-images.v26`
6 | `androidenv.androidPkgs.all.system-images.v25`
6 | `androidenv.androidPkgs.all.packages.platform-tools`
5 | `xcodeenv`
5 | `varnishPackages`
5 | `varnish77Packages`
5 | `uefitoolPackages`
5 | `ubootPythonTools`
5 | `tflint-plugins`
5 | `tex-gyre-math`
5 | `sublime3Packages`
5 | `singularity-tools`
5 | `python314Packages.bootstrap`
5 | `python313Packages.bootstrap`
5 | `pub2nix`
5 | `postgresqlVersions`
5 | `postgresqlJitVersions`
5 | `openraPackages_2019`
5 | `octave-kernel.definition`
5 | `nginxModules.video-thumbextractor`
5 | `nginxModules.secure-token`
5 | `nginxModules.pagespeed`
5 | `nginxModules.lua-upstream`
5 | `nginxModules.http_proxy_connect_module_v25`
5 | `nginxModules.http_proxy_connect_module_v24`
5 | `mplus-outline-fonts`
5 | `kicadAddons`
5 | `fusePackages`
5 | `_experimental-update-script-combinators`
5 | `devShellTools`
5 | `curaPlugins`
5 | `cpp2a-kernel`
5 | `cpp17-kernel`
5 | `cpp14-kernel`
5 | `cpp11-kernel`
5 | `binlore`
5 | `androidStudioForPlatformPackages`
5 | `androidenv.meta`
5 | `androidenv.androidPkgs.all.system-images.v32`
5 | `androidenv.androidPkgs.all.system-images.v31`
5 | `androidenv.androidPkgs.all.system-images.v27`
5 | `androidenv.androidPkgs.all.system-images.v25.google_apis`
5 | `androidenv.androidPkgs.all.system-images.v24.default`
5 | `androidenv.androidPkgs.all.system-images.v24`
5 | `androidenv.androidPkgs.all.system-images.v23.google_apis`
5 | `androidenv.androidPkgs.all.system-images.v23.default`
5 | `androidenv.androidPkgs.all.system-images.v22.google_apis`
5 | `androidenv.androidPkgs.all.system-images.v22.default`
5 | `androidenv.androidPkgs.all.system-images.v21.google_apis`
5 | `androidenv.androidPkgs.all.system-images.v21.default`
5 | `androidenv.androidPkgs.all`
4 | `webos`
4 | `skawarePackages.cleanPackaging`
4 | `rizinPlugins`
4 | `plover`
4 | `openraPackages_2019.engines`
4 | `openraPackages`
4 | `openconnectPackages`
4 | `nixos-artwork`
4 | `nginxModules.zstd`
4 | `nginxModules.vod`
4 | `nginxModules.upstream-tarantool`
4 | `nginxModules.spnego-http-auth`
4 | `nginxModules.pam`
4 | `nginxModules.modsecurity`
4 | `nginxModules.ipscrub`
4 | `nginxModules.geoip2`
4 | `nginxModules.echo`
4 | `nginxModules.dav`
4 | `nginxModules.brotli`
4 | `nginxModules.auth-a2aclr`
4 | `nginxModules.akamai-token-validate`
4 | `mkspiffs-presets`
4 | `linuxKernel.rtPackages`
4 | `linuxKernel.rpiPackages`
4 | `linuxKernel.packageAliases`
4 | `kakouneUtils`
4 | `jupyter-kernel`
4 | `jupyter-console`
4 | `jsonSchemaCatalogs.tests`
4 | `jetbrains.plugins`
4 | `isabelle-components`
4 | `gancioPlugins`
4 | `factorio-utils`
4 | `error-inject`
4 | `deviceTree`
4 | `cutterPlugins`
4 | `clojupyter`
4 | `checkpointBuildTools`
4 | `authentik-outposts`
4 | `anki-utils`
4 | `androidenv.androidPkgs.all.system-images.VanillaIceCream`
4 | `androidenv.androidPkgs.all.system-images.v36_1`
4 | `androidenv.androidPkgs.all.system-images.v35x`
4 | `androidenv.androidPkgs.all.system-images.v30.google_apis_playstore`
4 | `androidenv.androidPkgs.all.system-images.v30.google_apis`
4 | `androidenv.androidPkgs.all.system-images.v29.google_apis_playstore`
4 | `androidenv.androidPkgs.all.system-images.v29.google_apis`
4 | `androidenv.androidPkgs.all.system-images.v29.default`
4 | `androidenv.androidPkgs.all.system-images.v28.google_apis_playstore`
4 | `androidenv.androidPkgs.all.system-images.v28.google_apis`
4 | `androidenv.androidPkgs.all.system-images.v28.default`
4 | `androidenv.androidPkgs.all.system-images.v27.default`
4 | `androidenv.androidPkgs.all.system-images.v26.google_apis`
4 | `androidenv.androidPkgs.all.system-images.v26.default`
4 | `androidenv.androidPkgs.all.system-images.v25.default`
4 | `androidenv.androidPkgs.all.system-images.v24.google_apis`
4 | `androidenv.androidPkgs.all.system-images.v23`
4 | `androidenv.androidPkgs.all.system-images.v22`
4 | `androidenv.androidPkgs.all.system-images.v21`
4 | `androidenv.androidPkgs.all.system-images.v17.default`
4 | `androidenv.androidPkgs.all.system-images.v16.default`
4 | `androidenv.androidPkgs.all.system-images.CANARY`
4 | `androidenv.androidPkgs.all.system-images.Baklava`
3 | `wolfram-for-jupyter-kernel`
3 | `translatelocally-models.passthru`
3 | `sway-contrib`
3 | `sane-drivers`
3 | `pythonDocs.text`
3 | `pythonDocs.pdf_letter`
3 | `pythonDocs.pdf_a4`
3 | `pythonDocs.html`
3 | `pythonCondaPackages`
3 | `ociTools`
3 | `nginxModules.zip`
3 | `nginxModules.vts`
3 | `nginxModules.url`
3 | `nginxModules.upstream-check`
3 | `nginxModules.upload`
3 | `nginxModules.sysguard`
3 | `nginxModules.subsFilter`
3 | `nginxModules.sts`
3 | `nginxModules.stream-sts`
3 | `nginxModules.statsd`
3 | `nginxModules.sorted-querystring`
3 | `nginxModules.slowfs-cache`
3 | `nginxModules.sla`
3 | `nginxModules.shibboleth`
3 | `nginxModules.set-misc`
3 | `nginxModules.rtmp`
3 | `nginxModules.push-stream`
3 | `nginxModules.pinba`
3 | `nginxModules.naxsi`
3 | `nginxModules.mpeg-ts`
3 | `nginxModules.moreheaders`
3 | `nginxModules.live`
3 | `nginxModules.limit-speed`
3 | `nginxModules.fluentd`
3 | `nginxModules.fancyindex`
3 | `nginxModules.develkit`
3 | `nginxModules.coolkit`
3 | `nginxModules.cache-purge`
3 | `nginxModules.aws-auth`
3 | `moodle-utils`
3 | `lixPackageSets.renamedDeprecatedLixVersions`
3 | `interception-tools-plugins`
3 | `expidus`
3 | `dockapps.dockapps-sources`
3 | `coqPackages.contribs`
3 | `androidenv.androidPkgs.all.system-images.VanillaIceCream.page_size_16kb`
3 | `androidenv.androidPkgs.all.system-images.VanillaIceCream.google_apis_playstore`
3 | `androidenv.androidPkgs.all.system-images.VanillaIceCream.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v36x.google_apis_playstore`
3 | `androidenv.androidPkgs.all.system-images.v36x.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v36x`
3 | `androidenv.androidPkgs.all.system-images.v36.page_size_16kb`
3 | `androidenv.androidPkgs.all.system-images.v36.google_apis_playstore`
3 | `androidenv.androidPkgs.all.system-images.v36.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v36.android-wear`
3 | `androidenv.androidPkgs.all.system-images.v36.android-tv`
3 | `androidenv.androidPkgs.all.system-images.v36_1.page_size_16kb`
3 | `androidenv.androidPkgs.all.system-images.v36_1.google_apis_playstore`
3 | `androidenv.androidPkgs.all.system-images.v36_1.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v35x.google_apis_playstore`
3 | `androidenv.androidPkgs.all.system-images.v35x.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v35x.android-wear`
3 | `androidenv.androidPkgs.all.system-images.v35.page_size_16kb`
3 | `androidenv.androidPkgs.all.system-images.v35.google_apis_playstore`
3 | `androidenv.androidPkgs.all.system-images.v35.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v35.default`
3 | `androidenv.androidPkgs.all.system-images.v35.android-wear`
3 | `androidenv.androidPkgs.all.system-images.v34x.google_apis_playstore`
3 | `androidenv.androidPkgs.all.system-images.v34x.android-automotive`
3 | `androidenv.androidPkgs.all.system-images.v34x`
3 | `androidenv.androidPkgs.all.system-images.v34.google_apis_playstore`
3 | `androidenv.androidPkgs.all.system-images.v34.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v34.default`
3 | `androidenv.androidPkgs.all.system-images.v34.android-wear`
3 | `androidenv.androidPkgs.all.system-images.v34.android-tv`
3 | `androidenv.androidPkgs.all.system-images.v33x.google_apis_playstore`
3 | `androidenv.androidPkgs.all.system-images.v33.google_apis_playstore`
3 | `androidenv.androidPkgs.all.system-images.v33.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v33.default`
3 | `androidenv.androidPkgs.all.system-images.v33.android-wear`
3 | `androidenv.androidPkgs.all.system-images.v33.android-tv`
3 | `androidenv.androidPkgs.all.system-images.v33.android-automotive`
3 | `androidenv.androidPkgs.all.system-images.v32.google_apis_playstore`
3 | `androidenv.androidPkgs.all.system-images.v32.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v32.default`
3 | `androidenv.androidPkgs.all.system-images.v32.android-automotive-playstore`
3 | `androidenv.androidPkgs.all.system-images.v31.google_apis_playstore`
3 | `androidenv.androidPkgs.all.system-images.v31.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v31.default`
3 | `androidenv.androidPkgs.all.system-images.v31.android-tv`
3 | `androidenv.androidPkgs.all.system-images.v30.default`
3 | `androidenv.androidPkgs.all.system-images.v30.android-wear`
3 | `androidenv.androidPkgs.all.system-images.v27.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v25.android-wear`
3 | `androidenv.androidPkgs.all.system-images.v23.android-tv`
3 | `androidenv.androidPkgs.all.system-images.v21.android-tv`
3 | `androidenv.androidPkgs.all.system-images.v19.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v19.default`
3 | `androidenv.androidPkgs.all.system-images.v19`
3 | `androidenv.androidPkgs.all.system-images.v18.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v18.default`
3 | `androidenv.androidPkgs.all.system-images.v18`
3 | `androidenv.androidPkgs.all.system-images.v17.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v17`
3 | `androidenv.androidPkgs.all.system-images.v16.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v16`
3 | `androidenv.androidPkgs.all.system-images.v15.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v15.default`
3 | `androidenv.androidPkgs.all.system-images.v15`
3 | `androidenv.androidPkgs.all.system-images.v10.google_apis`
3 | `androidenv.androidPkgs.all.system-images.v10.default`
3 | `androidenv.androidPkgs.all.system-images.v10`
3 | `androidenv.androidPkgs.all.system-images.UpsideDownCakePrivacySandbox.google_apis_playstore`
3 | `androidenv.androidPkgs.all.system-images.UpsideDownCake`
3 | `androidenv.androidPkgs.all.system-images.TiramisuPrivacySandbox.google_apis_playstore`
3 | `androidenv.androidPkgs.all.system-images.TiramisuPrivacySandbox.google_apis`
3 | `androidenv.androidPkgs.all.system-images.TiramisuPrivacySandbox`
3 | `androidenv.androidPkgs.all.system-images.CANARY.page_size_16kb`
3 | `androidenv.androidPkgs.all.system-images.CANARY.google_apis_playstore`
3 | `androidenv.androidPkgs.all.system-images.CANARY.google_apis`
3 | `androidenv.androidPkgs.all.system-images.Baklava.page_size_16kb`
3 | `androidenv.androidPkgs.all.system-images.Baklava.google_apis_playstore`
3 | `androidenv.androidPkgs.all.system-images.Baklava.google_apis`
3 | `androidenv.androidPkgs.all.packages.extras`
3 | `androidenv.androidPkgs.all.addons.v13`
3 | `androidenv.androidPkgs.all.addons.v12`
2 | `supercolliderPlugins`
2 | `pythonDocs.texinfo`
2 | `openraPackages.engines`
2 | `nixBufferBuilders`
2 | `dwarf-fortress-packages.dfVersions`
2 | `androidenv.passthru`
2 | `androidenv.androidPkgs.all.system-images.v33x`
2 | `androidenv.androidPkgs.all.system-images.v30.android-tv`
2 | `androidenv.androidPkgs.all.system-images.v30.android-automotive-playstore`
2 | `androidenv.androidPkgs.all.system-images.v29.android-tv`
2 | `androidenv.androidPkgs.all.system-images.v29.android-automotive-playstore`
2 | `androidenv.androidPkgs.all.system-images.v28.android-wear`
2 | `androidenv.androidPkgs.all.system-images.v28.android-tv`
2 | `androidenv.androidPkgs.all.system-images.v28.android-automotive-playstore`
2 | `androidenv.androidPkgs.all.system-images.v27.google_apis_playstore`
2 | `androidenv.androidPkgs.all.system-images.v27.android-tv`
2 | `androidenv.androidPkgs.all.system-images.v26.google_apis_playstore`
2 | `androidenv.androidPkgs.all.system-images.v26.android-wear`
2 | `androidenv.androidPkgs.all.system-images.v26.android-tv`
2 | `androidenv.androidPkgs.all.system-images.v25.google_apis_playstore`
2 | `androidenv.androidPkgs.all.system-images.v25.android-tv`
2 | `androidenv.androidPkgs.all.system-images.v24.google_apis_playstore`
2 | `androidenv.androidPkgs.all.system-images.v24.android-tv`
2 | `androidenv.androidPkgs.all.system-images.v22.android-tv`
2 | `androidenv.androidPkgs.all.system-images.v14.default`
2 | `androidenv.androidPkgs.all.system-images.v14`
2 | `androidenv.androidPkgs.all.system-images.UpsideDownCakePrivacySandbox`
2 | `androidenv.androidPkgs.all.packages.tools`
2 | `androidenv.androidPkgs.all.addons.v9`
2 | `androidenv.androidPkgs.all.addons.v8`
2 | `androidenv.androidPkgs.all.addons.v7`
2 | `androidenv.androidPkgs.all.addons.v6`
2 | `androidenv.androidPkgs.all.addons.v5`
2 | `androidenv.androidPkgs.all.addons.v4`
2 | `androidenv.androidPkgs.all.addons.v3`
2 | `androidenv.androidPkgs.all.addons.v25`
2 | `androidenv.androidPkgs.all.addons.v24`
2 | `androidenv.androidPkgs.all.addons.v23`
2 | `androidenv.androidPkgs.all.addons.v22`
2 | `androidenv.androidPkgs.all.addons.v21`
2 | `androidenv.androidPkgs.all.addons.v19`
2 | `androidenv.androidPkgs.all.addons.v18`
2 | `androidenv.androidPkgs.all.addons.v17`
2 | `androidenv.androidPkgs.all.addons.v16`
2 | `androidenv.androidPkgs.all.addons.v15`
2 | `androidenv.androidPkgs.all.addons.v14`
2 | `androidenv.androidPkgs.all.addons.v11`
2 | `androidenv.androidPkgs.all.addons.v10`
1 | `texinfoPackages`
1 | `tests`
1 | `szurubooru.tests`
1 | `rocmPackages.meta`
1 | `perlInterpreters`
1 | `minimal-bootstrap`
1 | `elmPackages.elmLib`
1 | `androidenv.androidPkgs.all.system-images.UpsideDownCake.google_apis_playstore`
1 | `androidenv.androidPkgs.all.system-images.UpsideDownCake.google_apis`
1 | `androidenv.androidPkgs.all.packages.patcher`

### list of attributes with a sub attribute pkgs and the number of keys in them

note this was generated on commit 3497aa5c9457a9d88d71fa93a4a8368816fbeeba on  `x86_64-linux`  with
```nix
let
  pkgs = import <nixpkgs> { config.allowAliases = false; };
  lib = pkgs.lib;
in
lib.filterAttrs (
  _: v: (__tryEval v).success && v ? pkgs && (__tryEval v.pkgs).success && __isAttrs v.pkgs
) pkgs
|> __mapAttrs (_: v: __length (__attrNames v.pkgs))
```
Filtered out the more or less copies of top level like `pkgsCross.pkgs`, `__splicedPackages.pkgs` and such.

#keys | name | defined at | description
--- | --- | --- | ---
74 | octave.pkgs
74 | octaveFull.pkgs
73 | postgresql.pkgs
73 | postgresql_jit.pkgs
73 | postgresql_18.pkgs
73 | postgresql_18_jit.pkgs
73 | postgresql_17.pkgs
73 | postgresql_17_jit.pkgs
73 | postgresql_16.pkgs
73 | postgresql_16_jit.pkgs
73 | postgresql_15.pkgs
73 | postgresql_15_jit.pkgs
73 | postgresql_14.pkgs
73 | postgresql_14_jit.pkgs
27 | nodejs-slim.pkgs
27 | nodejs-slim_latest.pkgs
27 | nodejs-slim_25.pkgs
27 | nodejs-slim_24.pkgs
27 | nodejs-slim_22.pkgs
27 | nodejs-slim_20.pkgs
27 | nodejs.pkgs
27 | nodejs_latest.pkgs
27 | nodejs_25.pkgs
27 | nodejs_24.pkgs
27 | nodejs_22.pkgs
27 | nodejs_20.pkgs
16 | pulumi.pkgs
11 | gnuradio.pkgs
11 | gnuradioMinimal.pkgs
7 | cataclysmDDA.pkgs
7 | cataclysm-dda.pkgs
7 | cataclysm-dda-git.pkgs

### other known package sets

#keys | name | defined at | description
--- | --- | --- | ---

if you know of any other package sets hidden somewhere please tell me

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484418
