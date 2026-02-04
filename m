From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cytoolz: 1.0.1 -> 1.1.0, adopt
Date: Wed, 04 Feb 2026 00:16:34 +0000
Message-ID: <484805.rc2761591803@nixpkgs.nixlore.dev>
In-Reply-To: <484805.patch.55f4b296c09a@nixpkgs.nixlore.dev>
References: <484805@nixpkgs.nixlore.dev> <484805.patch.55f4b296c09a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484805#discussion_r2761591803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cytoolz/default.nix b/pkgs/development/python-modules/cytoolz/default.nix
> @@ -1,52 +1,50 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-beOEhm7+Nq7oA7iDcdORz03D1InHmypqsYUDUXEUPC0=";
>    };
>  
> +  postPatch = ''
> +    sed -i "/setuptools-git-versioning >=/d" pyproject.toml
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "dynamic = [\"version\"]" "version = \"${finalAttrs.version}\""

Should we add a setuptools-git-versioning stub that does exactly this?
