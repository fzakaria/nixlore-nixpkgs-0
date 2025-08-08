From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-swap: init at 156, nixos/llama-swap: init module
Date: Fri, 08 Aug 2025 06:07:28 +0000
Message-ID: <431871.rc2262018303@nixpkgs.nixlore.dev>
In-Reply-To: <431871.patch.ade8d6a9a016@nixpkgs.nixlore.dev>
References: <431871@nixpkgs.nixlore.dev> <431871.patch.ade8d6a9a016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431871#discussion_r2262018303
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    # can delete .git afterwards and maintain better reproducibility of the src.
> +    leaveDotGit = true;
> +    postFetch = ''
> +      cd "$out"
> +      git rev-parse HEAD > $out/COMMIT
> +      # '0000-00-00T00:00:00Z'
> +      date -u -d "@$(git log -1 --pretty=%ct)" "+'%Y-%m-%dT%H:%M:%SZ'" > $out/SOURCE_DATE_EPOCH
> +      find "$out" -name .git -print0 | xargs -0 rm -rf

```suggestion
      rm -rf .git
```
the PWD is already the root dir

since the result will be the same, hash shouldn't change
