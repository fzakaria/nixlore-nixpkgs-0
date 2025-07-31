From: "womeier" <womeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.wasmcert: init at 2.1.0
Date: Thu, 31 Jul 2025 19:07:57 +0000
Message-ID: <429920.rc2246179375@nixpkgs.nixlore.dev>
In-Reply-To: <429920.patch.2c355cc4dcf2@nixpkgs.nixlore.dev>
References: <429920@nixpkgs.nixlore.dev> <429920.patch.2c355cc4dcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429920#discussion_r2246179375
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/wasmcert/default.nix b/pkgs/development/coq-modules/wasmcert/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  releaseRev = v: "v${v}";
> +
> +  installPhase = ''
> +    dune install -p coq-wasm --prefix=$out --libdir $OCAMLFIND_DESTDIR
> +    wrapProgram $out/bin/wasm_coq_interpreter --prefix OCAMLPATH : $OCAMLPATH
> +
> +    # Dune places the Coq files in an unexpected folder structure, the following fixes that

Without the following lines, one can't import the package.
I think this is because dune places the *.vo files in `$out/lib/ocaml/4.14.2/site-lib/coq/user-contrib/Wasm`, instead of the seemingly expected `$out/lib/coq/8.20/user-contrib/Wasm`. 

Is that right/is there a better way of doing it?
