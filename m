From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] various: refactor and move to pkgs/by-name
Date: Sat, 14 Feb 2026 04:41:36 +0000
Message-ID: <486114.rc2806984815@nixpkgs.nixlore.dev>
In-Reply-To: <486114.rc2806725820@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev> <486114.rc2806725820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114#discussion_r2806984815
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/sks/package.nix b/pkgs/by-name/sk/sks/package.nix

oh i think this has something to do with pkgsStatic being cross `x86_64-linux ->  x86_64-linux-musl-static`

```nix
nix-repl> (pkgs.pkgsStatic.callPackage ({stdenv, ocaml-ng}: stdenv.mkDerivation {nativeBuildInputs = [ocaml-ng.ocamlPackages_latest.ocaml];}) {}).nativeBuildInputs
[
  «derivation /nix/store/2x9gfzf2d6jpjl6r7cpl94jff0m6qpn4-ocaml-5.4.0.drv»
]

nix-repl> (pkgs.pkgsStatic.callPackage ({stdenv, ocaml-ng}: stdenv.mkDerivation {buildInputs = [ocaml-ng.ocamlPackages_latest.ocaml];}) {}).buildInputs
[ ]

nix-repl> (pkgs.pkgsStatic.callPackage ({stdenv, ocaml-ng}: stdenv.mkDerivation {buildInputs = [ocaml-ng.ocamlPackages_latest.ocaml];}) {}).propagatedBuildInputs
[
  «derivation /nix/store/njnvmh7f8yfxjyb08aqvqfvnzw79409c-ocaml-static-x86_64-unknown-linux-musl-5.4.0.drv»
]
```
