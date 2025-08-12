From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: clean up withPlugins logic and support replacement
Date: Tue, 12 Aug 2025 22:24:25 +0000
Message-ID: <433072.rc2271422445@nixpkgs.nixlore.dev>
In-Reply-To: <433072.patch.63b06645110e@nixpkgs.nixlore.dev>
References: <433072@nixpkgs.nixlore.dev> <433072.patch.63b06645110e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433072#discussion_r2271422445
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
> @@ -83,43 +84,72 @@ caddy.overrideAttrs (
> [...]
> -            unset 'notfound[i]'
> -          fi
> -        done
> +      # put build info that we care about into `modules` list
> +      while read -r kind module version rest; do
> +        case "$kind" in
> +          'dep'|'=>')
> +            if [[ -n "$module" && -n "$version" ]]; then

The module and version is ultimately returned by https://pkg.go.dev/runtime/debug#BuildInfo.String. It's very unlikely they will ever be empty, but if you want to be defensive, maybe return an error instead of silently ignoring an empty value, in which case a fix is probably necessary?
