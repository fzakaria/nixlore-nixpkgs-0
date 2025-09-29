From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Mon, 29 Sep 2025 14:47:55 +0000
Message-ID: <433247.rc2388267021@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2388267021
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
> @@ -0,0 +1,233 @@
> [...]
> +      let
> +        overlay = import ./settings-overlay.nix { inherit lib stdenv apple-sdk; };
> +      in
> +      ''
> +        (cat ocp.toml | yj -tj; echo '${builtins.toJSON overlay}') |
> +        jq -s '.[0] * .[1]' | yj -jt > ocp.toml.1
> +        mv ocp.toml.1 ocp.toml
> +      '';

If you agree, we can just copy the ocp.toml from source to nixpkgs to avoid IFD.

Does pywrap support expanding variable in ocp.toml .e.g can we use $SDKROOT in ocp.toml, so we can submiit a patch to upstream and avoid maintaining our own ocp setting?
