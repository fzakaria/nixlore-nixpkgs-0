From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: fix static site export
Date: Tue, 13 Oct 2026 15:03:47 +0000
Message-ID: <570268.rc4260340257@nixpkgs.nixlore.dev>
In-Reply-To: <570268.patch.1b3de3422458@nixpkgs.nixlore.dev>
References: <570268@nixpkgs.nixlore.dev> <570268.patch.1b3de3422458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570268#discussion_r4260340257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr-cli/package.nix b/pkgs/by-name/st/structurizr-cli/package.nix
> @@ -69,12 +87,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    cp ${ui}/src/static.html static/index.html
> +
> +    # Normalise mtimes so the archive is reproducible; SOURCE_DATE_EPOCH is
> +    # 1980-01-01, which is also the earliest timestamp zip can represent.
> +    chmod -R u+w static
> +    find static -exec touch -d "@$SOURCE_DATE_EPOCH" {} +
> +    (cd static && zip -X -q -r ../src/main/resources/static.zip .)
> +    rm -rf static

```suggestion
    # Normalise mtimes to make the archive reproducible
    chmod -R u+w static
    find static -exec touch -d "@$SOURCE_DATE_EPOCH" {} +
    (cd static && zip -X -q -r ../src/main/resources/static.zip .)
    rm -rf static
```
