From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Sun, 28 Sep 2025 03:50:52 +0000
Message-ID: <433247.rc2384466592@nixpkgs.nixlore.dev>
In-Reply-To: <433247.rc2384426290@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.rc2384426290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2384466592
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
> @@ -0,0 +1,287 @@
> [...]
> +    ];
> +
> +    # Apply patches for OCP settings
> +    postPatch = ''
> +      (cat ocp.toml | yj -tj; echo '${ocpSettings}') |
> +        jq -s '.[0] * .[1]' | yj -jt > ocp.toml.1
> +      mv ocp.toml.1 ocp.toml
> +    '';

Some discussions i found usefull for understanding IFD limitation. https://github.com/NixOS/nixpkgs/issues/296856.  The solution: either use the previous method with jq/yj or copy the ocp.toml to nixpkgs to avoid IFD.
