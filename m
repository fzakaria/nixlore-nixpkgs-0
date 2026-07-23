From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: fix optional-dependencies.all
Date: Thu, 23 Jul 2026 14:59:00 +0000
Message-ID: <544749.rc3639127064@nixpkgs.nixlore.dev>
In-Reply-To: <544749.patch.77cedd026d25@nixpkgs.nixlore.dev>
References: <544749@nixpkgs.nixlore.dev> <544749.patch.77cedd026d25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544749#discussion_r3639127064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -18,6 +18,12 @@ let
> [...]
>    };
>  
> +  # we need datasets_3 for SpeechT5 embeddings
> +  datasets = python3Packages.datasets_3;
> +  colbert-ai = python3Packages.colbert-ai.override {
> +    inherit datasets;
> +  };
> +

Why not use pythonPackageExtensions?

```suggestion
  # we need datasets_3 for SpeechT5 embeddings
  colbert-ai = python3Packages.colbert-ai.override {
    datasets = python3Packages.datasets_3;
  };

```
