From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plamo-translate: init at 1.2.1
Date: Thu, 03 Dec 2026 08:19:07 +0000
Message-ID: <592373.rc4781765453@nixpkgs.nixlore.dev>
In-Reply-To: <592373.rc4776095654@nixpkgs.nixlore.dev>
References: <592373@nixpkgs.nixlore.dev> <592373.rc4776095654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592373#discussion_r4781765453
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plamo-translate/package.nix b/pkgs/by-name/pl/plamo-translate/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-55Q9uSTMPWVTDpVzGEk4vZOXB+WlIg2dPSpgZZQx1QI=";
> +  };
> +
> +  build-system = with pythonPackages; [ hatchling ];
> +
> +  # Upstream requires mlx-lm < 0.32. With 0.32, only the PLaMo 2 MLX checkpoints fail to load,
> +  # because their `model_file` now requires trust_remote_code. The default PLaMo 3 models work.

Also, I edited the comment at `disabledTests` because it refers to this comment.
```diff
  disabledTests = [
-   # Loads a PLaMo 2 MLX export, which mlx-lm >= 0.32 refuses (see pythonRelaxDeps)
+   # Uses a PLaMo 2 MLX export, which mlx-lm >= 0.32 can't load (upstream pins mlx-lm < 0.32)
    "test_standalone_export_matches_corrected_cli_model"
  ];
```
