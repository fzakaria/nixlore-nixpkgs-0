From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml: Enable tests for the ocaml compilers
Date: Tue, 20 Jan 2026 11:39:29 +0000
Message-ID: <479795.rc2707984770@nixpkgs.nixlore.dev>
In-Reply-To: <479795.patch.b6368258c3a2@nixpkgs.nixlore.dev>
References: <479795@nixpkgs.nixlore.dev> <479795.patch.b6368258c3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479795#discussion_r2707984770
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
> @@ -115,7 +117,9 @@ stdenv.mkDerivation (
>          "-host ${stdenv.hostPlatform.config}"
>          "-target ${stdenv.targetPlatform.config}"
>        ]
> -      ++ optional noNakedPointers (flags "--disable-naked-pointers" "-no-naked-pointers");
> +      ++ optional noNakedPointers (flags "--disable-naked-pointers" "-no-naked-pointers")
> +      ++ optional ocamltest "--enable-ocamltest";

Else I'd probably simply conditionalize this on `doCheck`...
