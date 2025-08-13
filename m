From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: clean up withPlugins logic and support replacement
Date: Wed, 13 Aug 2025 08:00:18 +0000
Message-ID: <433072.rc2272420567@nixpkgs.nixlore.dev>
In-Reply-To: <433072.patch.63b06645110e@nixpkgs.nixlore.dev>
References: <433072@nixpkgs.nixlore.dev> <433072.patch.63b06645110e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433072#discussion_r2272420567
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
> @@ -83,43 +84,70 @@ caddy.overrideAttrs (
> [...]
> -            unset 'notfound[i]'
> -          fi
> -        done
> +      # put build info that we care about into `modules` list
> +      while read -r kind module version _; do
> +        case "$kind" in
> +          'dep'|'=>')
> +            modules["$module"]="$version"

```suggestion
            modules[$module]=$version
```

quoting is unnecessary both for the assignment and the subscript (word splitting still resulting in one key).

forgot to mention for other subscript cases down below.
