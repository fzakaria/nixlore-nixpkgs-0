From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pointcloud: init at 1.2.5
Date: Mon, 27 Oct 2025 14:23:38 +0000
Message-ID: <454969.rc2465887491@nixpkgs.nixlore.dev>
In-Reply-To: <454969.patch.94ab1ba39c15@nixpkgs.nixlore.dev>
References: <454969@nixpkgs.nixlore.dev> <454969.patch.94ab1ba39c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454969#discussion_r2465887491
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pointcloud/package.nix b/pkgs/servers/sql/postgresql/ext/pointcloud/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/pgpointcloud/pointcloud/pull/379.patch";
> +      hash = "sha256-2UHFm331B14psIsRoNN+aSCkrsaqpe4X1g9LS1fBjhs=";
> +    })
> +  ];

Including a patch from a PR is against the contribution guidelines, *especially* with such an unstable URL (once you push to the PR, the hash will be invalidated).

I'd say... let's just skip cross-compilation support for the first version, and once this is fixed upstream follow up on it on the next update?

No need to block an otherwise fine PR on cross support, imho.
