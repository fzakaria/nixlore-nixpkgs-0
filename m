From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-matter-server: bundle dashboard
Date: Mon, 29 Sep 2025 13:10:54 +0000
Message-ID: <446981.rc2387905758@nixpkgs.nixlore.dev>
In-Reply-To: <446981.patch.b538e81bb4a1@nixpkgs.nixlore.dev>
References: <446981@nixpkgs.nixlore.dev> <446981.patch.b538e81bb4a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446981#discussion_r2387905758
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
> @@ -52,83 +62,132 @@ let
> [...]
> +        })
> +      ];
> +
> +      postPatch = ''
> +        substituteInPlace pyproject.toml \
> +        --replace-fail 'version = "0.0.0"' 'version = "${version}"'
> +        ${
> +          if withDashboard then

```suggestion
      ''
      ++ lib.optionalString withDashboard
```
