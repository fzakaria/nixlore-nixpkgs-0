From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-berry: 4.14.1 -> 4.18.0
Date: Sun, 23 Aug 2026 19:16:34 +0000
Message-ID: <555729.rc3839364899@nixpkgs.nixlore.dev>
In-Reply-To: <555729@nixpkgs.nixlore.dev>
References: <555729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555729#discussion_r3839364899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
> @@ -139,20 +139,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # Remove after upstream updates to Yarn 4.15
>      # https://github.com/prettier/prettier/blob/main/package.json#L265
> -    ./yarn-4.14-support.patch
> -  ];
> +    postFetch = ''
> +      cd $out
> +      sed -z -i 's/\n__metadata:\n  version: 8\n  cacheKey: 10\n/\n__metadata:\n  version: ${yarn-berry.lockfileVersion}\n  cacheKey: 10\n/g' yarn.lock
> +      sed -z -i 's/\nyarnPath: .yarn\/releases\/yarn-4.12.0.cjs\n/\napprovedGitRepositories:\n  - "**"\nenableScripts: true\n/g' .yarnrc.yml

I would be happier if we used subtituteInPlace or a patch to notice when this line can go again
