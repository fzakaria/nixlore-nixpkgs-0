From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.wasmcert: init at 2.1.0
Date: Fri, 01 Aug 2025 07:44:40 +0000
Message-ID: <429920.rc2247230330@nixpkgs.nixlore.dev>
In-Reply-To: <429920.rc2246179375@nixpkgs.nixlore.dev>
References: <429920@nixpkgs.nixlore.dev> <429920.rc2246179375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429920#discussion_r2247230330
X-GitHub-Login: proux01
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

Maybe using the `preInstall` and/or `postInstall` hook can save some ducplication from what mkCoqDerivation already does: https://github.com/NixOS/nixpkgs/blob/6cb4a27afaff139a7a831363057108d632e265f2/pkgs/build-support/coq/default.nix#L237-L241
