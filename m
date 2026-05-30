From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geobug: init at 0.9.1
Date: Sat, 30 May 2026 17:43:01 +0000
Message-ID: <526001.rc3329084928@nixpkgs.nixlore.dev>
In-Reply-To: <526001.patch.87784a4f09d3@nixpkgs.nixlore.dev>
References: <526001@nixpkgs.nixlore.dev> <526001.patch.87784a4f09d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526001#discussion_r3329084928
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geobug/package.nix b/pkgs/by-name/ge/geobug/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "tpikonen";
> +    repo = "geobug";
> +    tag = finalAttrs.version;
> +    hash = "sha256-u9+tCKE5zhX6PGl1IsYcqCT0Q1p/eP+V68N6ggAgDoQ=";
> +  };

https://github.com/NixOS/nixpkgs/pull/483216 implemented `fetchFromCodeberg`, consider using it
```suggestion
  src = fetchFromCodeberg {
    owner = "tpikonen";
    repo = "geobug";
    tag = finalAttrs.version;
    hash = "sha256-u9+tCKE5zhX6PGl1IsYcqCT0Q1p/eP+V68N6ggAgDoQ=";
  };
```
don't forget to import it
