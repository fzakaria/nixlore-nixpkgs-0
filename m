From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-unception: fix on darwin
Date: Wed, 06 Aug 2025 20:09:31 +0000
Message-ID: <431568.rc2258175137@nixpkgs.nixlore.dev>
In-Reply-To: <431568.rc2258166707@nixpkgs.nixlore.dev>
References: <431568@nixpkgs.nixlore.dev> <431568.rc2258166707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431568#discussion_r2258175137
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2745,8 +2745,14 @@ in
> [...]
> +    nvimSkipModules = [
> +      # Attempt rpc socket connection
> +      "client.client"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      "server.server"
> +      "unception"
> +    ];

Maybe moving the comment back to the `nvimSkipModules` attribute is enough then, if it applies to all list items?
