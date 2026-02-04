From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py3dtiles: init at 12.0.0
Date: Wed, 04 Feb 2026 08:57:28 +0000
Message-ID: <485301.rc2762901684@nixpkgs.nixlore.dev>
In-Reply-To: <485301.patch.987248f56a46@nixpkgs.nixlore.dev>
References: <485301@nixpkgs.nixlore.dev> <485301.patch.987248f56a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485301#discussion_r2762901684
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py3dtiles/default.nix b/pkgs/development/python-modules/py3dtiles/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +  ];
> +
> +  checkInputs = with finalAttrs.passthru.optional-dependencies; ply ++ las ++ ifc;
> +
> +  nativeInstallCheckInputs = [
> +    addBinToPathHook
> +  ];
> +

Disable benchmarks to reduce load on builder.

```suggestion

  pytestFlags = [ "--benchmark-disable" ];

```
