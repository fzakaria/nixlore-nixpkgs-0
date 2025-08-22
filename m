From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.buildRustPackage: miscelaneous modernization to unify `unpackPhase` and `cargoDeps.unpackPhase`
Date: Fri, 22 Aug 2025 11:56:50 +0000
Message-ID: <435278.rc2293526199@nixpkgs.nixlore.dev>
In-Reply-To: <435278.patch.cdb722fa01b2@nixpkgs.nixlore.dev>
References: <435278@nixpkgs.nixlore.dev> <435278.patch.cdb722fa01b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435278#discussion_r2293526199
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -15,6 +15,10 @@
>    windows,
>  }:
>  
> +let
> +  interpolateString =
> +    s: if lib.isList s then lib.concatMapStringsSep " " interpolateString s else "${s}";

Do we really need to support nested lists?
