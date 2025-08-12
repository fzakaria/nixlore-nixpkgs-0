From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: clean up withPlugins logic and support replacement
Date: Tue, 12 Aug 2025 22:27:19 +0000
Message-ID: <433072.rc2271432037@nixpkgs.nixlore.dev>
In-Reply-To: <433072.patch.63b06645110e@nixpkgs.nixlore.dev>
References: <433072@nixpkgs.nixlore.dev> <433072.patch.63b06645110e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433072#discussion_r2271432037
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
> @@ -83,43 +84,72 @@ caddy.overrideAttrs (
> [...]
> -            echo "Plugin \"$base\" not found in build:"
> -            echo "  specified: \"$base@$specified\""
> -            echo "  plugin does not exist in the xcaddy build output, open an issue in nixpkgs or upstream"
> +      # compare build-time (Nix side) against runtime (Caddy side)
> +      for spec in "''${notfound[@]}"; do
> +        if [[ "$spec" == *"="* ]]; then
> +            # orig=repl_mod@repl_ver
> +            orig="''${spec%%=*}"

Quoting is unnecessary for assignments. But the change is up to you.
