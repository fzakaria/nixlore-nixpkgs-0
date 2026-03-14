From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Sat, 14 Mar 2026 22:59:23 +0000
Message-ID: <493089.rc2935946123@nixpkgs.nixlore.dev>
In-Reply-To: <493089.patch.81de696839d7@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.patch.81de696839d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r2935946123
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +    tag = "py/v${finalAttrs.version}";
> +    hash = "sha256-DjCEnQ+H03Ga0My2qHGEEF4Ae5HnmlWNvwL+jLdo0pg=";
> +  };
> +  sourceRoot = "${finalAttrs.src.name}/py";
> +
> +  preBuild = ''
> +    substituteInPlace pyproject.toml --replace-fail 'setuptools~=77.0.3' setuptools
> +    patchShebangs protoc_plugin/plugin.py

Those should be in `postPatch`.
