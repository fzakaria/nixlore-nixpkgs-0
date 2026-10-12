From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] various: OCaml multiple outputs
Date: Mon, 12 Oct 2026 18:35:02 +0000
Message-ID: <567406.rc4251212820@nixpkgs.nixlore.dev>
In-Reply-To: <567406.patch.744f994f42d7@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev> <567406.patch.744f994f42d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406#discussion_r4251212820
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -45,6 +52,22 @@ lib.extendMkDerivation {
>  
>          strictDeps = true;
>  
> +        outputs =
> +          args.outputs or (

Doesn't this always take `arg.outputs` if set? So why do we then still have a boolean that checks for it in the fallback case, rather than just setting outputs to `["out" "dev" "man" "dev"]` in the fallback case?

I'd argue it would make the code much simpler if we would only keep that, and update callsites that have a custom `installPhase` to also set `outputs` explicitly (not sure how feasible, and maybe only worthwhile if the only other place using the `splitOutputs` bool ends up not needing to be conditonalized on it, see comment below.
