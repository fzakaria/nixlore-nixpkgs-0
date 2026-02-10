From: "jozuas" <jozuas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.21.8
Date: Tue, 10 Feb 2026 21:28:16 +0000
Message-ID: <477892.c3880805910@nixpkgs.nixlore.dev>
In-Reply-To: <477892@nixpkgs.nixlore.dev>
References: <477892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477892#issuecomment-3880805910
X-GitHub-Login: jozuas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at this PR, I was wondering how it would succeed to build. I have a fork of ParadeDB with Lindera stripped out to build ParadeDB on NixOS - https://github.com/jozuas/paradedb.

I ran `nixpkgs-review pr 477892` and it failed to build on a Linux server I have:
```
$ nix build --file /nix/store/ihslwbxj0y8jv0730zn2qna5vjn90pl3-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/jnorkus/.cache/nixpkgs-review/pr-477892/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1964883-2126190529/tmpn4yfi4rd' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/jnorkus/.cache/nixpkgs-review/pr-477892/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-1964883-2126190529/tmpfidovr4v.nix --argstr attrs-path /home/jnorkus/.cache/nixpkgs-review/pr-477892/attrs.nix
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
warning: download buffer is full; consider increasing the 'download-buffer-size' setting
error: Cannot build '/nix/store/2lw9gxfjyczggy7b1hbhfvd82s8v3fcj-pg_search-0.21.5.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/swldq9cn7l826hr250yrq5mwgxdl7y99-pg_search-0.21.5
       Last 25 log lines:
       >
       >
       >   cargo:warning=Could not find directory of OpenSSL installation, and this `-sys` crate cannot proceed without this knowledge. If OpenSSL is installed and this crate had trouble finding it,  you can set the `OPENSSL_DIR` environment variable for the compilation process. See stderr section below for further information.
       >
       >   --- stderr
       >
       >
       >   Could not find directory of OpenSSL installation, and this `-sys` crate cannot
       >   proceed without this knowledge. If OpenSSL is installed and this crate had
       >   trouble finding it,  you can set the `OPENSSL_DIR` environment variable for the
       >   compilation process.
       >
       >   Make sure you also have the development packages of openssl installed.
       >   For example, `libssl-dev` on Ubuntu or `openssl-devel` on Fedora.
       >
       >   If you're in a situation where you think the directory *should* be found
       >   automatically, please open a bug at https://github.com/rust-openssl/rust-openssl
       >   and include information about your system as well as this message.
       >
       >   $HOST = x86_64-unknown-linux-gnu
       >   $TARGET = x86_64-unknown-linux-gnu
       >   openssl-sys = 0.9.111
       >
       >
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/2lw9gxfjyczggy7b1hbhfvd82s8v3fcj-pg_search-0.21.5.drv
error: Cannot build '/nix/store/miwsp25r8n0gw08w7j2ww2k9mdzwd5n7-review-shell.drv'.
       Reason: 5 dependencies failed.
       Output paths:
         /nix/store/zmbxbsf7p8lrpqbr9qamswhiysdv8s43-review-shell

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/477892
--------- Report for 'x86_64-linux' ---------
5 packages failed to build:
postgresql14Packages.pg_search postgresql15Packages.pg_search postgresql16Packages.pg_search postgresql17Packages.pg_search postgresql18Packages.pg_search

1 package built:
nixpkgs-manual
```

For reference, the NixOS derivation that I have which builds on both Apple Silicon Mac and NixOS server is:
```
{ pkgs, postgresql }:

let
  # Create an overlay with the new pgrx version
  pgrxOverlay = self: super: {
    cargo-pgrx_0_16_0 = super.rustPlatform.buildRustPackage rec {
      pname = "cargo-pgrx";
      version = "0.16.1";

      src = super.fetchCrate {
        inherit version pname;
        hash = "sha256-AjoBr+/sEPdzbD0wLUNVm2syCySkGaFOFQ70TST1U9w=";
      };

      cargoHash = "sha256-95DHq5GLnAqb3bbKwwaeBeKEmkfRh81ZTRaJ7L59DAg=";

      nativeBuildInputs = [
        super.pkg-config
      ];

      buildInputs = [
        super.openssl
      ];

      preCheck = ''
        export PGRX_HOME=$(mktemp -d)
      '';

      checkFlags = [
        "--skip=command::schema::tests::test_parse_managed_postmasters"
      ];
    };
  };

  overlayedPkgs = import pkgs.path {
    inherit (pkgs) system;
    overlays = [ pgrxOverlay ];
    config.allowBroken = true;
  };
in

overlayedPkgs.buildPgrxExtension rec {
  cargo-pgrx = overlayedPkgs.cargo-pgrx_0_16_0;
  pname = "pg-search";
  version = "0.20.6";

  # ParedeDB depends on Lindera tokenizer for Asian languages
  # We don't need it, and it's a massive pain in the ass to build in pure Nix
  src = overlayedPkgs.fetchFromGitHub {
    owner = "jozuas";
    repo = "paradedb";
    rev = "25743379e0f40c1403e0d31ff4e0685b2277354d";
    hash = "sha256-BDC1It31odEWKwenzSmXpKy+yoOMoIk/AS17y+sjUhg=";
    fetchSubmodules = true;
  };

  doCheck = false;

  cargoHash = "sha256-OqW7CG3HyIh9wf7HIqFcMNBZqWtc+hSHZAOmRdCfan8=";

  # pg-search build for 0.18.11 and pgrx 0.15.0 (specified in Cargo.lock) crashes
  #    --> pg_search/src/api/operator.rs:229:42
  #     |
  # 229 |     let mut tupdesc = pg_sys::TupleDesc::default();
  #     |                                          ^^^^^^^ function or associated item not found in `*mut TupleDescData`
  #
  # Patching with Claude suggestion
  postPatch = ''
    # Fix TupleDesc::default() issue with pgrx 0.15.0
    sed -i 's/let mut tupdesc = pg_sys::TupleDesc::default();/let mut tupdesc: pg_sys::TupleDesc = std::ptr::null_mut();/' \
      pg_search/src/api/operator.rs
  '';

  nativeBuildInputs = [
    overlayedPkgs.pkg-config
    overlayedPkgs.cargo-pgrx_0_16_0
  ];

  buildInputs = [
    overlayedPkgs.openssl
  ];

  cargoPgrxFlags = [
    "-p"
    "pg_search"
  ];

  inherit postgresql;

  meta = {
    homepage = "https://github.com/jozuas/paradedb";
    description = "Full text search for PostgreSQL using the BM25 algorithm";
    license = overlayedPkgs.lib.licenses.agpl3Plus;
    platforms = postgresql.meta.platforms;
  };
}
```
