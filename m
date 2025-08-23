From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.buildRustPackage: miscelaneous modernization to unify `unpackPhase` and `cargoDeps.unpackPhase`
Date: Sat, 23 Aug 2025 02:28:40 +0000
Message-ID: <435278.rc2295025509@nixpkgs.nixlore.dev>
In-Reply-To: <435278.rc2293526199@nixpkgs.nixlore.dev>
References: <435278@nixpkgs.nixlore.dev> <435278.rc2293526199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435278#discussion_r2295025509
X-GitHub-Login: ShamrockLee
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

Nope. I'll make it stricter.
