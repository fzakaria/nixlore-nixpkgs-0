From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Tue, 30 Jun 2026 09:04:28 +0000
Message-ID: <534051.rc3497496462@nixpkgs.nixlore.dev>
In-Reply-To: <534051.patch.b3b92a52b4e0@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev> <534051.patch.b3b92a52b4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051#discussion_r3497496462
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/findlib/default.nix b/pkgs/development/tools/ocaml/findlib/default.nix
> @@ -73,13 +74,19 @@ stdenv.mkDerivation rec {
>          exit 1
>        fi
>      }
> +    stripOCamlReferences () {
> +      if [[ -n "''${dontStripOCamlReferences-}" || ! -d "$prefix" ]]; then return; fi

Is might be worth documenting this `dontStripOCamlReferences`  setting.
