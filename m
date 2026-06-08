From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 20:51:54 +0000
Message-ID: <525997.rc3376287029@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376287029
X-GitHub-Login: copilot-pull-request-reviewer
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

Within the Python package set overlay, referencing `pkgs.prototools.fixtures` hard-codes the top-level package set and can bypass overrides (e.g., if `prototools` is overridden in the overlay stack). Prefer sourcing this via the surrounding package sets (e.g., `super.prototools.fixtures`, depending on how this file is scoped) so it participates correctly in overlays and stays consistent with the rest of the package set.
