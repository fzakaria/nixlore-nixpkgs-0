From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Thu, 23 Jul 2026 19:24:36 +0000
Message-ID: <544859.rc3640804392@nixpkgs.nixlore.dev>
In-Reply-To: <544859.rc3639811317@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev> <544859.rc3639811317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#discussion_r3640804392
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -68,29 +56,32 @@ let
> [...]
>      ];
>    };
> +
> +  # The paperless_ai want tiktoken's cl100k_base tokenizer. If not provided, they would try to download them and fail.
> +  # Seed tiktoken's on-disk cache instead so the tests can run and succeed offline; it keys cached files by sha1 of the download URL.
> +  tiktokenCacheDir = linkFarm "paperless-ngx-tiktoken-cache" [
> +    {
> +      name = "9b5ad71b2ce5302211f9c61530b329a4922fc6a4";

Oh, you mean the `linkFarm` entry name, that makes more sense then xD

We can't actually change that one, that's the file hash and that's what it addresses the file by, changing it makes the tests not find it and fail.

Is there a way to set a different name for the download FOD and the final filename?
