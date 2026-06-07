From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vsketch: init at 1.2.0, vpype: init at 1.15.0, pnoise: init at 0.2.0
Date: Sun, 07 Jun 2026 19:44:19 +0000
Message-ID: <528799.rc3369972484@nixpkgs.nixlore.dev>
In-Reply-To: <528799.patch.9860fd036eaa@nixpkgs.nixlore.dev>
References: <528799@nixpkgs.nixlore.dev> <528799.patch.9860fd036eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528799#discussion_r3369972484
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vpype/default.nix b/pkgs/development/python-modules/vpype/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-CQofiMiII43wdE3gF5udnzgpzYi6xguISQ4+OXqErtM=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "pyphen>=0.14,<0.16" "pyphen==${pyphen.version}"
> +  '';

```suggestion
    pythonRelaxDeps = [ "pyphen" ];

```
