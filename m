From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 21:31:07 +0000
Message-ID: <525997.rc3376481295@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376481295
X-GitHub-Login: copilot-pull-request-reviewer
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

This introduces a likely evaluation cycle: `prototext-codec` pulls `src` from `pkgs.prototools`, while `pkgs.prototools` (in `pkgs/by-name/pr/prototools/package.nix`) includes `python3Packages.protoscan`, which is defined in the same Python package set. That can lead to infinite recursion during evaluation. To fix, avoid referencing `pkgs.prototools` from within `python-packages.nix`—instead, factor out a shared `src` (and/or `fixtures`) derivation that does not depend on `python3Packages.*`, and have both `prototools` and `prototext-codec` consume that shared value directly.
