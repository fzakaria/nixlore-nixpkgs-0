From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.frama-c-lannotate: init at 0.2.4
Date: Tue, 09 Dec 2025 14:37:02 +0000
Message-ID: <467858.c3632591703@nixpkgs.nixlore.dev>
In-Reply-To: <467858@nixpkgs.nixlore.dev>
References: <467858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467858#issuecomment-3632591703
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did a change but I am not fully sure this is what you meant.

not quite, what we want here is to override the entire ocaml package set for framac

you can either:

```nix
...
let
  framac' = pkgs.framac.override {
    inherit ocamlPackages; # use the auto populated ocamlPackages (refers to self at callsite not pkgs.ocamlPackages)
  };
in
...
```

or override at call site (and get rid of the override in pkgs/development/ocaml-modules/frama-c/default.nix):

```nix
...
# i like this one better ;)
         frama-c = callPackage ../development/ocaml-modules/frama-c {
           framac = pkgs.framac.override { ocamlPackages = self; };
         }
...
```

you can test it out with smth like

```console
$ nom-build -A ocaml-ng.ocamlPackages_5_2.frama-c-lannotate
$ nom-build -A ocaml-ng.ocamlPackages_5_3.frama-c-lannotate
$ nom-build -A ocaml-ng.ocamlPackages_5_4.frama-c-lannotate
```

btw pkgs/by-name/fr/framac/package.nix is missing camlzip in build inputs, i'm getting

```nix
       > File "src/dune", line 53, characters 122-125:
       > 53 |   (libraries frama-c.init fpath str unix zarith ocamlgraph dynlink yaml.unix yojson menhirLib dune-site dune-site.plugins zip)
       >                                                                                                                                ^^^
       > Error: Library "zip" not found.
       > -> required by library "frama-c.kernel" in _build/default/src
       > -> required by executable empty_file in src/init/boot/dune:45
       > -> required by _build/default/src/init/boot/empty_file.exe
       > -> required by _build/install/default/bin/frama-c
       > -> required by _build/default/frama-c.install
       > -> required by alias install
```

when trying to build with a non default ocaml version
