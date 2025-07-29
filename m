From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfreebuds: init at 0.17.1
Date: Tue, 29 Jul 2025 11:57:57 +0000
Message-ID: <428681.rc2239569096@nixpkgs.nixlore.dev>
In-Reply-To: <428681.patch.800e12d84865@nixpkgs.nixlore.dev>
References: <428681@nixpkgs.nixlore.dev> <428681.patch.800e12d84865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428681#discussion_r2239569096
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfreebuds/package.nix b/pkgs/by-name/op/openfreebuds/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  };
> +
> +  pyproject = true;
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace "psutil<7.0.0,>=6.1.0" "psutil<=7.0.0,>=6.1.0"
> +  '';

```suggestion
  pythonRelaxDeps = [ "psutil" ];
```
