From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Thu, 23 Jul 2026 16:44:55 +0000
Message-ID: <544859.rc3639839267@nixpkgs.nixlore.dev>
In-Reply-To: <544859.patch.f696eba92a91@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev> <544859.patch.f696eba92a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#discussion_r3639839267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -68,29 +56,32 @@ let
> [...]
> +
> +  # The paperless_ai want tiktoken's cl100k_base tokenizer. If not provided, they would try to download them and fail.
> +  # Seed tiktoken's on-disk cache instead so the tests can run and succeed offline; it keys cached files by sha1 of the download URL.
> +  tiktokenCacheDir = linkFarm "paperless-ngx-tiktoken-cache" [
> +    {
> +      name = "9b5ad71b2ce5302211f9c61530b329a4922fc6a4";
> +      path = fetchurl {
> +        url = "https://openaipublic.blob.core.windows.net/encodings/cl100k_base.tiktoken";

```suggestion
        url = "https://web.archive.org/web/20260723164258/https://openaipublic.blob.core.windows.net/encodings/cl100k_base.tiktoken";
```
just to make sure that does not change
