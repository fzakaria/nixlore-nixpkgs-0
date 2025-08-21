From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: split into multiple files
Date: Thu, 21 Aug 2025 09:50:45 +0000
Message-ID: <433695.rc2290523943@nixpkgs.nixlore.dev>
In-Reply-To: <433695.rc2278835089@nixpkgs.nixlore.dev>
References: <433695@nixpkgs.nixlore.dev> <433695.rc2278835089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433695#discussion_r2290523943
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -1,256 +1,44 @@
> [...]
> -                nixpkgs.pkgs = nixpkgs.legacyPackages.x86_64-linux;
> -              }
> -        */
> -        readOnlyPkgs = ./nixos/modules/misc/nixpkgs/read-only.nix;
> +        inherit (imports.nixos.outputs.htmlDocs) nixosManual;
> +        inherit (imports.doc.outputs.htmlDocs) nixpkgsManual;
>        };
> +      inherit (imports.nixos.outputs) nixosModules;

Well, using `intersectAttrs` and `//` is not as elegant as we would like Nixpkgs flake.nix. Not a good look, either. Any chance of `inherit` inheriting the source position any time soon? Is that merely a matter of implementation? Was it discussed?
