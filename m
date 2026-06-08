From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 21:49:52 +0000
Message-ID: <525997.rc3376559220@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3376481295@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3376481295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376559220
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13159,6 +13161,15 @@ self: super: with self; {
> [...]
> +  protoscan = callPackage ../development/python-modules/protoscan { };
> +
> +  prototext-codec = callPackage ../development/python-modules/prototext-codec {
> +    prototoolsFixtures = pkgs.callPackage ../by-name/pr/prototools/fixtures.nix {
> +      src = pkgs.prototools.src;
> +    };
> +    pythonProtobuf = self.protobuf;
> +  };

Done. Refactored the source fetch into a standalone pkgs/by-name/pr/prototools/src.nix (a plain fetchFromGitHub with no dependencies on any Python package). python-packages.nix now calls src.nix and fixtures.nix directly — there is no reference to pkgs.prototools anywhere in the Python package set. The dependency graph is fully acyclic.
