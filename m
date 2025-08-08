From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-swap: init at 156, nixos/llama-swap: init module
Date: Fri, 08 Aug 2025 07:55:14 +0000
Message-ID: <431871.rc2262214611@nixpkgs.nixlore.dev>
In-Reply-To: <431871.rc2262018303@nixpkgs.nixlore.dev>
References: <431871@nixpkgs.nixlore.dev> <431871.rc2262018303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431871#discussion_r2262214611
X-GitHub-Login: 06kellyjac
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

this is a common pattern.

```
λ rg "\-name \.git \-print0" --count-matches | awk -F: '{s+=$2} END {print s}'
45
```

https://github.com/NixOS/nixpkgs/commit/9d7932e349942db74ec2c3a7030085c77d7a3716#diff-2781420d92792cbc2471e058d776f10a032c5519459f07df791f395b9bde29f5R12-R22

It'll find any `.git` dirs across the whole output and is the exact command ran if you don't enable `leaveDotGit`.
Since the intention is to: grab extra info, then go back to `leaveDotGit = false;` behavior, I'd rather keep it

https://github.com/NixOS/nixpkgs/blob/67bb48c4c8e327417d6d5aa7e538244b209e852b/pkgs/build-support/fetchgit/nix-prefetch-git#L348
