From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 21:23:19 +0000
Message-ID: <525997.rc3376445604@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3376287029@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3376287029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376445604
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13159,6 +13161,13 @@ self: super: with self; {
> [...]
>    protonup-ng = callPackage ../development/python-modules/protonup-ng { };
>  
> +  protoscan = callPackage ../development/python-modules/protoscan { };
> +
> +  prototext-codec = callPackage ../development/python-modules/prototext-codec {
> +    prototoolsFixtures = pkgs.prototools.fixtures;
> +    pythonProtobuf = self.protobuf;
> +  };

OK. We refactored the fixtures derivation into a standalone fixtures.nix file (at pkgs/by-name/pr/prototools/fixtures.nix) that takes only protobuf and src as inputs. python-packages.nix now calls it directly via pkgs.callPackage ../by-name/pr/prototools/fixtures.nix { src = pkgs.prototools.src; }, which only pulls in the source tarball (a fixed-output derivation) — not prototools as a whole, and in particular not   python3Packages.protoscan. The circular dependency smell is eliminated.
