From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.frama-c-lannotate: init at 0.2.4
Date: Thu, 04 Dec 2025 16:40:23 +0000
Message-ID: <467858.c3613153787@nixpkgs.nixlore.dev>
In-Reply-To: <467858@nixpkgs.nixlore.dev>
References: <467858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467858#issuecomment-3613153787
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An other possible workaround is to define a custom package with the frama-c OCaml library at the right place:

~~~
let
  frama-c = stdenv.mkDerivation {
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
in
…
~~~
