From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpu-usage-waybar: init at 0.1.24
Date: Sun, 28 Dec 2025 22:34:20 +0000
Message-ID: <474242.rc2649968687@nixpkgs.nixlore.dev>
In-Reply-To: <474242.patch.a2c4f19c0d13@nixpkgs.nixlore.dev>
References: <474242@nixpkgs.nixlore.dev> <474242.patch.a2c4f19c0d13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474242#discussion_r2649968687
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-usage-waybar/package.nix b/pkgs/by-name/gp/gpu-usage-waybar/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-RGSPOuhxF2JcfmifCfvslXr46cN+XpgjnS4z7pbLbBc=";
> +  };
> +
> +  cargoHash = "sha256-FsH8WtgkHeD3PrU2oBIyQdqouTmKO7amTE3tZRAPpqE=";
> +
> +  nativeBuildInputs = [
> +    addDriverRunpath

If you use `autoAddDriverRunpath` instead the fixup hook will be automatically added, so `postFixup` won't be needed.
```suggestion
    autoAddDriverRunpath
```
