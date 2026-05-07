From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fakecloud: init at 0.13.3, buildGithubBinary: init
Date: Thu, 07 May 2026 16:09:26 +0000
Message-ID: <517036.rc3202929631@nixpkgs.nixlore.dev>
In-Reply-To: <517036.patch.2c54662decf9@nixpkgs.nixlore.dev>
References: <517036@nixpkgs.nixlore.dev> <517036.patch.2c54662decf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517036#discussion_r3202929631
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/github-binary/update.nix b/pkgs/build-support/github-binary/update.nix
> @@ -0,0 +1,71 @@
> [...]
> +    echo "buildGithubBinary update: $sources_json not found (run from inside the nixpkgs checkout)" >&2
> +    exit 1
> +  fi
> +
> +  old_version=$(jq --raw-output ".version" < "$sources_json")
> +  latest_version=$(curl -s "https://api.github.com/repos/${owner}/${repo}/releases?per_page=1" \
> +    | jq --raw-output ".[0].tag_name" \
> +    | sed 's/^${tagPrefix}//')

```suggestion
    | jq --raw-output ".[].tag_name" \
    | grep -E '^${tagPrefix}' \
    | sed 's/^${tagPrefix}//' \
    | head -n1 )
```
