From: "erics118" <erics118@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-sbx: init at 0.34.0
Date: Wed, 17 Jun 2026 18:25:07 +0000
Message-ID: <524195.rc3430551240@nixpkgs.nixlore.dev>
In-Reply-To: <524195.rc3430318617@nixpkgs.nixlore.dev>
References: <524195@nixpkgs.nixlore.dev> <524195.rc3430318617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524195#discussion_r3430551240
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

For linux, the tar file unpacks into a `docker-sbx/` folder. The builder automatically detects this as the output folder, and uses it

For macOS, it just produces a whole set of files directly into cwd rather nicely into a subdirectory. Auto-detection fails b/c there are three folders that are created, `bin`, `libexec`, `completions` and it doesn't know whcih one to use. We have to manually specify that the cwd should be used, rather than one of those three folders.
