From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mustache: 3.1.0 -> 3.3.0
Date: Mon, 29 Dec 2025 20:13:01 +0000
Message-ID: <474697.rc2651694771@nixpkgs.nixlore.dev>
In-Reply-To: <474697.patch.11a30544ee43@nixpkgs.nixlore.dev>
References: <474697@nixpkgs.nixlore.dev> <474697.patch.11a30544ee43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474697#discussion_r2651694771
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mustache/default.nix b/pkgs/development/ocaml-modules/mustache/default.nix
> @@ -5,26 +5,28 @@
> [...]
>  
> -  doCheck = true;
> -  checkInputs = [ ounit ];
> +  doCheck = false; # Disabled because of "Error: Program mustache-ocaml not found in the tree or in PATH"
> +  checkInputs = [
> +    ezjsonm
> +    ounit2
> +  ];

What about removing the `checkInputs` altogether, since the tests are broken?
