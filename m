From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] various: OCaml multiple outputs
Date: Mon, 12 Oct 2026 18:22:35 +0000
Message-ID: <567406.rc4251111507@nixpkgs.nixlore.dev>
In-Reply-To: <567406.patch.744f994f42d7@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev> <567406.patch.744f994f42d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406#discussion_r4251111507
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -35,6 +35,13 @@ lib.extendMkDerivation {
> [...]
>          }
>          ."${dune-version}";
> +
> +      # OCaml libraries, and the dependencies they propagate, are only needed
> +      # to build other packages. Unless the package chooses its outputs or
> +      # installs itself, install them into "dev", so that they stay out of the
> +      # runtime closure of "out". Man pages and documentation go to "man" and
> +      # "doc".

```suggestion
      # OCaml libraries, and the dependencies they propagate, are only needed
      # to build other packages. Unless the package chooses its outputs or
      # uses a custom installPhase, those are installed into "dev", rather than "out",
      # to minimize the "out" runtime closure.
      # Man pages and documentation go to "man" and "doc".
```
