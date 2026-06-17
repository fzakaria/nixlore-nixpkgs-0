From: "erics118" <erics118@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-sbx: init at 0.34.0
Date: Wed, 17 Jun 2026 17:45:15 +0000
Message-ID: <524195.rc3430318617@nixpkgs.nixlore.dev>
In-Reply-To: <524195.patch.d8dbd33a5ef0@nixpkgs.nixlore.dev>
References: <524195@nixpkgs.nixlore.dev> <524195.patch.d8dbd33a5ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524195#discussion_r3430318617
X-GitHub-Login: erics118
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +        hash = "sha256-wAfMhHlUDQlSQBxVbne0JT0JSR1Fzkp4gSjYVG4jrEM=";
> +      }
> +    else
> +      throw "Unsupported host platform ${stdenv.hostPlatform.system}";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +

We also need to add this line, because extracts to top level rather than the docker-sbx/ directory


```suggestion

sourceRoot = if stdenv.hostPlatform.isDarwin then "." else "docker-sbx";
```
