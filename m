From: "MMongelli99" <MMongelli99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Mon, 19 Oct 2026 02:20:50 +0000
Message-ID: <573955.c6258281084@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6258281084
X-GitHub-Login: MMongelli99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacefrogg I have successfully compiled the hello CLI and the factor GUI for MacOS.

Thank you @toastal for the starter script.
- I ran into issues with `codesign`, which I was able to get around by granting impure sandbox access to `"/usr/bin/codesign"` (tried including `darwin.sigtool` at first but that didn't work)
- Then there was an issue in the `installPhase` trying to copy a file `libfactor.a` that wasn't in the build output, so I overrode the install phase to copy the relevant files to `$out`
- Finally, I hit some permissions issues getting the vocab source into the final build, which I got around initially by `chmod`'ing stuff, but was able to do it more cleanly by compiling the vocab in with factor directly, see `mkFactorUnwrappedWithExtraVocabs`

Not sure if these approahches are idiomatic in factor world but hope this is useful as validation that GUI is supported:
https://github.com/user-attachments/assets/6f6fe2df-c57b-4f23-8557-4d1f9be5f246
```nix
# release.nix

{ system ? builtins.currentSystem }:

assert (system == "aarch64-darwin") || throw ''
  This script is *supposed* to be for testing "aarch64-darwin", but this system is "${system}".
''; 

let

  nixpkgs = builtins.fetchTarball {
    url = "https://github.com/spacefrogg/nixpkgs/archive/refs/heads/factor-pcre.tar.gz";
    sha256 = "1hf0yifrz6681506hblzzllvc52iy6yia06wka43wkjkqrkshhh0"; # Bump if needed!
  };

  pkgs = import nixpkgs {
    inherit system;
    config.allowUnsupportedSystem = true;
    overlays = [
      (_final: prev: {
        factorPackages = prev.factorPackages.override {
          factor-unwrapped = prev.factorPackages.factor-unwrapped.overrideAttrs (oldAttrs: {

            __impureHostDeps = (oldAttrs.__impureHostDeps or []) ++ [ "/usr/bin/codesign" ];

            preBuild = (oldAttrs.preBuild or "") + /* bash */ ''
              export PATH="$PATH:/usr/bin"
            '';

            installPhase = /* bash */ ''
              runHook preInstall

              contents=" \
                factor Factor.app factor.image \
                libfactor.dylib libfactor-ffi-test.dylib \
                boot.unix-arm.64.image \
                LICENSE.txt README.md \
                basis core extra misc \
              "

              dst="$out/lib/factor"

              mkdir -p "$dst"
              cp -r $contents "$dst"

              runHook postInstall
            '';

            meta = (oldAttrs.meta or {}) // {
              platforms = (oldAttrs.meta.platforms or []) ++ [ "aarch64-darwin" ];
            };

          });
        };
      })
    ];
  };

  vocabSrc = pkgs.symlinkJoin {
    name = "hello-darwin-src";
    paths = [
      (pkgs.writeTextDir "hello/darwin/darwin.factor" /* factor */ ''
        USING: io ;
        IN: hello.darwin
        : greet ( -- ) "Hello, Darwin" print ;
        MAIN: greet
      '')
      (pkgs.writeTextDir "hello/darwin/author.txt" "toastal")
    ];
  };

  factor-no-gui-with-vocabs = let 

    mkFactorUnwrappedWithExtraVocabs = factor-unwrapped: vocabs: 
      factor-unwrapped.overrideAttrs (oldAttrs: {
        postInstall = (oldAttrs.postInstall or "") + pkgs.lib.concatMapStringsSep "\n" (vocab: ''
          cp -r '${vocab}/.' "$out/lib/factor/extra/"
        '') vocabs;
        passthru = (oldAttrs.passthru or {}) // { inherit vocabs; };
      });

      inherit (pkgs.factorPackages) factor-no-gui factor-unwrapped;

      vocabs = [ vocabSrc ];

  in (factor-no-gui.override {
    factor-unwrapped = mkFactorUnwrappedWithExtraVocabs factor-unwrapped vocabs;
  }).overrideAttrs (_oldAttrs: { doInstallCheck = false; });

  hello = (pkgs.factorPackages.buildFactorApplication {

    pname = "hello-darwin";
    version = "0-attempt";
    src = vocabSrc;
    vocabName = "hello.darwin";
    binName = "hello-darwin";

    /* 
    * factor-minimal breaks installPhase: empty runtimePaths makes
    * makeWrapper abort on `--prefix PATH : ""`. factor-no-gui keeps one
    * default bin so the prefix is non-empty. 
    */
    factor-lang = factor-no-gui-with-vocabs;

    inherit (factor-no-gui-with-vocabs) passthru; 

  }).overrideAttrs (oldAttrs: {

    __impureHostDeps = (oldAttrs.__impureHostDeps or []) ++ [ "/usr/bin/getconf" ];

    preBuild = (oldAttrs.preBuild or "") + /* bash */ ''
      export PATH="$PATH:/usr/bin"
    '';

    buildPhase = builtins.replaceStrings 
      [ ''cp "$TMPDIR/factor-temp"/*.image'' ]
      [ ''cp "$(getconf DARWIN_USER_TEMP_DIR)org.factorcode.Factor"/*.image'' ]
      oldAttrs.buildPhase;

  });

in { 
  inherit (pkgs.factorPackages) factor-unwrapped; # factor darwin
  inherit 
    vocabSrc # vocab for hello darwin
    factor-no-gui-with-vocabs # factor darwin with hello darwin vocab
    hello # hello darwin CLI app
  ; 
}
```
