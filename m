From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.frama-c-lannotate: init at 0.2.4
Date: Thu, 04 Dec 2025 17:03:32 +0000
Message-ID: <467858.c3613274789@nixpkgs.nixlore.dev>
In-Reply-To: <467858@nixpkgs.nixlore.dev>
References: <467858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467858#issuecomment-3613274789
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I'll then use one of your patches and try to fix the `framac` package separately. What do you think of my suggestions of having an `ocamlPackages.frama-c` package (in `pkgs/development/ocaml-modules/frama-c/default.nix`) that would be something like:

```nix
stdenv.mkDerivation {
    pname = "ocaml${ocaml.version}-frama-c";
    inherit (framac) version;

    src = null;

    unpackPhase = "true";

    buildInputs = [ findlib ];

    propagatedBuildInputs = [
      ppx_deriving
      yaml
      camlzip
      menhirLib
      yojson
      ocamlgraph
      zarith
    ];

    installPhase = ''
      mkdir -p $OCAMLFIND_DESTDIR
      for p in ${framac}/lib/*
      do
          ln -s $p $OCAMLFIND_DESTDIR/
      done
    '';

  };
```

And then to use this one in `frama-c-lannotate`. I'm thinking about doing so because I actually intend to package other projects that are having the same issue (for instance `luncov`). Should I go this way or duplicate the custom module in each package depending on `frama-c`?
