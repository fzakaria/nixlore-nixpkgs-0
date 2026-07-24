From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: fix optional-dependencies.all
Date: Fri, 24 Jul 2026 00:03:08 +0000
Message-ID: <544749.rc3642118584@nixpkgs.nixlore.dev>
In-Reply-To: <544749.rc3639127064@nixpkgs.nixlore.dev>
References: <544749@nixpkgs.nixlore.dev> <544749.rc3639127064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544749#discussion_r3642118584
X-GitHub-Login: booxter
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

@SuperSandro2000 What is `pythonPackageExtensions`?..

---

If you mean what's in the suggestion, then the reason to do it the original way is because I need to refer to the same `datasets` variable below, to make sure that both the `datasets` injected into `colbert-ai` **and** the `datasets` injected via `dependencies` are of the same major version. Otherwise there's a risk they diverge again and the package `optional-dependencies.all` gets broken again.
