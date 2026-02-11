From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alt-ergo-free: 2.4.3 and ocamlPackages.ocplib-simplex: 0.4.1
Date: Wed, 11 Feb 2026 18:13:59 +0000
Message-ID: <488760.rc2794757587@nixpkgs.nixlore.dev>
In-Reply-To: <488760.patch.d520389055d3@nixpkgs.nixlore.dev>
References: <488760@nixpkgs.nixlore.dev> <488760.patch.d520389055d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488760#discussion_r2794757587
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocplib-simplex/0_4.nix b/pkgs/development/ocaml-modules/ocplib-simplex/0_4.nix
> @@ -0,0 +1,41 @@
> [...]
> +  autoreconfHook,
> +  ocaml,
> +  findlib,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ocplib-simplex";
> +  version = "0.4.1";

since we have ocplib-simplex `0.5,1` you probably just want to use overrideAttrs on the original package and feed that in your `alt-ergo-free` package.
```
(ocplib-simplex.overrideAttrs (oldAttrs: {
  src = fetchFromGitHub {
    owner = "OCamlPro";
    repo = pname;
    rev = "v0.4.1";
    hash = "";
  };
})
```
Although I can't estimate what else you need to override
