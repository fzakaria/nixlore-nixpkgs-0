From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mustache: 3.1.0 -> 3.3.0
Date: Tue, 30 Dec 2025 00:38:29 +0000
Message-ID: <474697.rc2651996992@nixpkgs.nixlore.dev>
In-Reply-To: <474697.rc2651694771@nixpkgs.nixlore.dev>
References: <474697@nixpkgs.nixlore.dev> <474697.rc2651694771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474697#discussion_r2651996992
X-GitHub-Login: vog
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

I'd propose to leave them in, as these lines at least ensure that the tests do compile (even though they don't run successfully).

Moreover, I was hoping to get some adjust on how to fix those.
