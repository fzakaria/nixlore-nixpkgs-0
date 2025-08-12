From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: clean up withPlugins logic and support replacement
Date: Tue, 12 Aug 2025 22:28:04 +0000
Message-ID: <433072.rc2271434545@nixpkgs.nixlore.dev>
In-Reply-To: <433072.patch.63b06645110e@nixpkgs.nixlore.dev>
References: <433072@nixpkgs.nixlore.dev> <433072.patch.63b06645110e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433072#discussion_r2271434545
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
> @@ -83,43 +84,72 @@ caddy.overrideAttrs (
> [...]
> +        if [[ "$spec" == *"="* ]]; then
> +            # orig=repl_mod@repl_ver
> +            orig="''${spec%%=*}"
> +            repl="''${spec#*=}"
> +            repl_mod="''${repl%@*}"
> +            repl_ver="''${repl#*@}"
> +
> +            if [[ -z "''${modules[$orig]}" ]]; then

Quoting is unnecessary after `-z`
