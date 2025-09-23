From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] witsy: init at 2.14.0
Date: Tue, 23 Sep 2025 06:16:17 +0000
Message-ID: <445258.rc2371269089@nixpkgs.nixlore.dev>
In-Reply-To: <445258.patch.cafbb6ba8abe@nixpkgs.nixlore.dev>
References: <445258@nixpkgs.nixlore.dev> <445258.patch.cafbb6ba8abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445258#discussion_r2371269089
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/witsy/package.nix b/pkgs/by-name/wi/witsy/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +  makeCacheWritable = true;
> +
> +  npmFlags = [ "--ignore-scripts" ];
> +
> +  postPatch = ''
> +    # Remove the problematic Git dependency @vue/test-utils which has install scripts requiring rollup
> +    # This is a dev dependency used for testing and not needed for the build
> +    ${jq}/bin/jq 'del(.devDependencies."@vue/test-utils")' package.json > package.json.tmp

```suggestion
    ${lib.getExe jq} 'del(.devDependencies."@vue/test-utils")' package.json | ${lib.getExe' moreutils "sponge"} package.json
```
The same changes are made to other places
