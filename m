From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:55:08 +0000
Message-ID: <525997.rc3378227171@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3378155813@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3378155813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378227171
X-GitHub-Login: douzebis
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

Fixed. `src` is now defined once in the `let` binding for `prototext-codec` and passed to both the derivation and `fixtures.nix` via `inherit src`.
