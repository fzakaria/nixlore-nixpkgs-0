From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:36:19 +0000
Message-ID: <525997.rc3378155813@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378155813
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13159,6 +13172,27 @@ self: super: with self; {
> [...]
> +      src = pkgs.callPackage ../by-name/pr/prototools/src.nix { };
> +      distInfoMetadata = pkgs.callPackage ../by-name/pr/prototools/make-dist-info.nix {
> +        pname = "prototext-codec";
> +        inherit version;
> +      };
> +      prototoolsFixtures = pkgs.callPackage ../by-name/pr/prototools/fixtures.nix {
> +        src = pkgs.callPackage ../by-name/pr/prototools/src.nix { };
> +      };

This re-calls `src.nix` to fetch the same `prototools` source even though `src` is already defined for the surrounding package. Passing the existing `src` through (instead of creating another fetch derivation) reduces duplication and makes it harder for `prototext-codec` and its fixtures to drift if the source expression ever changes.
