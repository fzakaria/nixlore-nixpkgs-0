From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jackett: option for ServerConfig.json
Date: Fri, 03 Oct 2025 20:40:25 +0000
Message-ID: <429104.rc2403296835@nixpkgs.nixlore.dev>
In-Reply-To: <429104.patch.a002cc71f181@nixpkgs.nixlore.dev>
References: <429104@nixpkgs.nixlore.dev> <429104.patch.a002cc71f181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429104#discussion_r2403296835
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jackett.nix b/nixos/modules/services/misc/jackett.nix
> @@ -58,6 +64,18 @@ in
> [...]
> +          set -euo pipefail
> +          umask 077 # ServerConfig.json should be 700
> +
> +          config_file="${cfg.dataDir}/ServerConfig.json"
> +          generated="{}"
> +          [ -f "$config_file" ] && generated=$(cat "$config_file")
> +
> +          nixcfg='${builtins.toJSON cfg.serverConfig}'

This is not safe as the JSON may contain `'`. Either encode it properly (there are helpers in nixpkgs) or better yet is to put this into an environment variable or file so that it can be read with no encoding required.
