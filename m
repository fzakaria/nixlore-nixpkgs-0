From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Tue, 24 Feb 2026 23:59:17 +0000
Message-ID: <485482.rc2850121152@nixpkgs.nixlore.dev>
In-Reply-To: <485482.rc2830280115@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev> <485482.rc2830280115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#discussion_r2850121152
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree-part-import/package.nix b/pkgs/by-name/in/inventree-part-import/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    version = "0.19.0";
> +    src = fetchFromGitHub {
> +      owner = "inventree";
> +      repo = "inventree-python";
> +      tag = "0.19.0";
> +      hash = "sha256-38VGCFoJ7i+oB2LuqRwi5joe7Nd/VKlhWEZnZAg8z10=";
> +    };
> +  });

The issue is that it can lead to conflicts in user environments. In python land, at most one version of each package can be present in the environment.
Hence, we try to avoid relying on such overrides as much as possible.

Now, because this is a leaf package, it should not be an issue. I didn't notice at first.
