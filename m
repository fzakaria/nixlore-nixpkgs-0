From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Thu, 23 Jul 2026 19:19:38 +0000
Message-ID: <544859.rc3640773376@nixpkgs.nixlore.dev>
In-Reply-To: <544859.rc3639811317@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev> <544859.rc3639811317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#discussion_r3640773376
X-GitHub-Login: SuperSandro2000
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

When you see it being downloaded into the nix store you cannot know what it is. 

```suggestion
      name = "cl100k_base.tiktoken";
```
