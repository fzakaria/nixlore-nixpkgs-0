From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-unception: fix on darwin
Date: Wed, 06 Aug 2025 20:06:53 +0000
Message-ID: <431568.rc2258169672@nixpkgs.nixlore.dev>
In-Reply-To: <431568.patch.178dcba3f7f0@nixpkgs.nixlore.dev>
References: <431568@nixpkgs.nixlore.dev> <431568.patch.178dcba3f7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431568#discussion_r2258169672
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2745,8 +2745,14 @@ in
> [...]
> -    # Attempt rpc socket connection
> -    nvimSkipModules = "client.client";
> +    nvimSkipModules = [
> +      # Attempt rpc socket connection
> +      "client.client"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      "server.server"

Same `rpc` error for these?
