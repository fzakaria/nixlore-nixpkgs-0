From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lely-core: init at 2.3.5
Date: Fri, 19 Sep 2025 18:48:37 +0000
Message-ID: <444393.rc2364112258@nixpkgs.nixlore.dev>
In-Reply-To: <444393.patch.d2d20b91c809@nixpkgs.nixlore.dev>
References: <444393@nixpkgs.nixlore.dev> <444393.patch.d2d20b91c809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444393#discussion_r2364112258
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lely-core/package.nix b/pkgs/by-name/le/lely-core/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitLab {
> +    owner = "lely_industries";
> +    repo = "lely-core";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-PuNE/lKsNNd4KDEcSsaz+IfP2hgT5M5VgLY1kVy1KCc=";
> +  };
> +

optional suggestion: to distribute the weight of files (headers take 1.7 MB, libs take 6.7 MB), you can add more outputs
```suggestion
  outputs = [
    "out"
    "dev"
    "lib"
  ];
```
no further setup needed, `mkDerivation` knows how to handle these

yes, the sizes might be minuscule, but if you wish
