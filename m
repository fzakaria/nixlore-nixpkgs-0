From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: clean up withPlugins logic and support replacement
Date: Tue, 12 Aug 2025 22:17:10 +0000
Message-ID: <433072.rc2271413255@nixpkgs.nixlore.dev>
In-Reply-To: <433072.patch.63b06645110e@nixpkgs.nixlore.dev>
References: <433072@nixpkgs.nixlore.dev> <433072.patch.63b06645110e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433072#discussion_r2271413255
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
> @@ -83,43 +84,72 @@ caddy.overrideAttrs (
> [...]
> -        module="''${module}@''${version}"
> -        for i in "''${!notfound[@]}"; do
> -          if [[ ''${notfound[i]} = ''${module} ]]; then
> -            unset 'notfound[i]'
> -          fi
> -        done
> +      # put build info that we care about into `modules` list
> +      while read -r kind module version rest; do

since `rest` is never used, maybe use `_` to make the intent clear?
