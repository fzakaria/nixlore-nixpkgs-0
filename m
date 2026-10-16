From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Fri, 16 Oct 2026 10:16:39 +0000
Message-ID: <573955.c6213282046@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6213282046
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacefrogg Impatience got the best of me… I ran this Nix script, which I am having @MMongelli99 run on `aarch64-darwin` tomorrow to test a minimal setup, but on my `aarch64-linux` Sailfish OS phone with the UI killed to free up RAM.

```nix
{ system ? builtins.currentSystem }:

let
  nixpkgs = builtins.fetchTarball {
    url = "https://github.com/spacefrogg/nixpkgs/archive/refs/heads/factor-pcre.tar.gz";
    # Bump if needed!
    sha256 = "sha256:1hf0yifrz6681506hblzzllvc52iy6yia06wka43wkjkqrkshhh0";
  };

  pkgs = import nixpkgs {
    inherit system;
    config.allowUnsupportedSystem = true;
    overlays = [
      (final: prev: {
        factorPackages = prev.factorPackages.override {
          factor-unwrapped = prev.factorPackages.factor-unwrapped.overrideAttrs (old: {
            meta = (old.meta or { }) // {
              platforms = (old.meta.platforms or [ ]) ++ [ "aarch64-linux" "aarch64-darwin" ];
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

in
pkgs.lib.warnIf 
  (system != "aarch64-darwin")
  "This script is *supposed* to be for testing “aarch64-darwin”, but this system is “${system}”"
  pkgs.factorPackages.buildFactorApplication {
    pname = "hello-darwin";
    version = "0-attempt";
    src = vocabSrc;
    vocabName = "hello.darwin";
    binName = "hello-darwin";
    # factor-minimal breaks installPhase: empty runtimePaths makes
    # makeWrapper abort on `--prefix PATH : ""`. factor-no-gui keeps one
    # default bin so the prefix is non-empty.
    factor-lang = pkgs.factorPackages.factor-no-gui.overrideAttrs {
      doInstallCheck = false;
    };
    passthru = { inherit vocabSrc; };  
  }
```

```console
$ uname -srm
Linux 5.4.210-sodp aarch64
$ nix-build --builders "" factor-darwin.nix
This script is *supposed* to be for testing “aarch64-darwin”, but this system is “aarch64-linux”
/nix/store/52zfm91ayqc01gqn8j4gw0917v1v5yqi-hello-darwin-0-attempt
$ tree result
result/
├── bin
│   └── hello-darwin
└── lib
    └── factor
        └── hello.darwin
            ├── colors
            │   ├── css-colors.txt
            │   ├── factor-colors.txt
            │   ├── rgb.txt
            │   └── solarized-colors.txt
            ├── hello.darwin.out
            └── hello.darwin.out.image

6 directories, 7 files
$ result/bin/hello-darwin 
Hello, Darwin
```

This does *not* test any GUI stuff, but it does show that at least for scripting, Factor builds/compiles/runs. It took like 35 minutes to run lol.
