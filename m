From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Mon, 29 Sep 2025 15:06:02 +0000
Message-ID: <433247.rc2388324410@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2388324410
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
> @@ -0,0 +1,233 @@
> [...]
> +      "OCP.gp"
> +    ];
> +
> +    meta = {
> +      description = "Python wrapper for OCCT generated using pywrap";
> +      homepage = "https://github.com/CadQuery/OCP";
> +      license = lib.licenses.asl20;
> +      maintainers = with lib.maintainers; [ tnytown ];

maybe add 
```
broken = (lib.versions.majorMinor finalAttrs.version) != (lib.versions.majorMinor opencascade-occt');
```
to not block upgrade of opencascade-occt
