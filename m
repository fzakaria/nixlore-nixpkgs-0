From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Wed, 04 Mar 2026 00:41:36 +0000
Message-ID: <496253.c3994474881@nixpkgs.nixlore.dev>
In-Reply-To: <496253@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#issuecomment-3994474881
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my opinion ideally it would be nice to have a way in the already existing helix derivation to remove a subset of grammars and then define helix-unwrapped starting by helix and disabling all the grammars, in this case if someone wants an helix with just a few grammars it's still easy to get by just using override.

@aciceri The problem with this approach is that overriding the grammars would trigger a full rebuild of Helix.



I think we may rewrite wrapped helix like 
```
{
  lib,
  stdenv,
  runCommand,
  makeWrapper,
  helix-unwrapped,
  grammers ? [ ],
  removeReferencesTo,
  pkgs,
  tree-sitter,
  lockedGrammars ? lib.importJSON ./grammars.json,
  grammarsOverlay ? (
    final: prev: {
      tree-sitter-sql = prev.tree-sitter-sql.override {
        generate = false;
      };
      tree-sitter-qmljs = prev.tree-sitter-qmljs.overrideAttrs {
        dontCheckForBrokenSymlinks = true;
      };
    }
  ),
}:

stdenv.mkDerivation (
  finalAttrs:
  let
    lockedVersionsOverlay =
      final: prev:
      lib.mapAttrs (
        drvName: grammar:
        let
          lockedGrammar = lockedGrammars.${lib.removePrefix "tree-sitter-" drvName};
        in
        (prev.${drvName}.override {
          location = lockedGrammar.subpath;
        }).overrideAttrs
          {
            version = lib.sources.shortRev lockedGrammar.nurl.args.rev;
            src = (pkgs.${lockedGrammar.nurl.fetcher} lockedGrammar.nurl.args);
          }
      ) prev;

    tree-sitter-grammars =
      lib.filterAttrs
        (
          drvName: _:
          if grammers == [ ] then
            lib.hasAttr (lib.removePrefix "tree-sitter-" drvName) lockedGrammars
          else
            builtins.elem (lib.removePrefix "tree-sitter-" drvName) grammers
        )
        (
          tree-sitter.grammarsScope.overrideScope (
            lib.composeExtensions lockedVersionsOverlay grammarsOverlay
          )
        );

    # Dynamic libraries for the grammars always use the `.so` extension, also on Darwin (should use `.dylib`)
    # See here: https://github.com/helix-editor/helix/pull/14982
    # Switch to `stdenv.hostPlatform.extensions.sharedLibrary` once the fix above reaches the next release

    grammarsFarm = runCommand "helix-grammars" { } (
      lib.concatMapAttrsStringSep "\n" (_: grammar: ''
        install -D ${grammar}/parser $out/${grammar.language}.so
        ${lib.getExe removeReferencesTo} -t ${grammar} $out/${grammar.language}.so
      '') (lib.filterAttrs (_: lib.isDerivation) tree-sitter-grammars)
    );

    runtimeDir = runCommand "helix-runtime" { } ''
      mkdir -p $out
      ln -s ${grammarsFarm} $out/grammars
    '';
  in
  {
    name = "helix";
    inherit (helix-unwrapped) version meta;
    nativeBuildInputs = [ makeWrapper ];

    buildCommand = ''
      mkdir -p $out/bin
      ln -s ${helix-unwrapped}/share $out/share
      makeWrapper ${helix-unwrapped}/bin/hx $out/bin/hx --set HELIX_RUNTIME ${runtimeDir} 
    '';

    passthru = {
      updateScript = ./update.sh;
      runtime = runtimeDir;
      inherit tree-sitter-grammars;
    };
  }
)

```
`helix.override{ grammers=["nix" "bash" ];}` only rebuild `HELIX_RUNTIME`, and helix-unwrapped is unchanged. 

~~I’m not very familiar with the tree-sitter. If you agree with this direction, we can consider refactoring the wrapped Helix implementation later.~~

~~For now, this is just a first step, so it look duplicated compared to the current Helix packaging.~~
