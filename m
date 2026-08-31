From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodebb: init at 4.15.1
Date: Mon, 31 Aug 2026 22:32:39 +0000
Message-ID: <556079.rc3899008061@nixpkgs.nixlore.dev>
In-Reply-To: <556079.patch.90784f7ab8c3@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev> <556079.patch.90784f7ab8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079#discussion_r3899008061
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nodebb.nix b/nixos/modules/services/web-apps/nodebb.nix
> @@ -0,0 +1,392 @@
> [...]
> +    plugins = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      default = defaultPlugins;
> +      defaultText = lib.literalExpression ''
> +        (lib.filter (p: p != "nodebb-plugin-web-push" || lib.hasPrefix "https://" config.services.nodebb.settings.url)
> +          config.services.nodebb.package.defaultPlugins)
> +        ++ (config.services.nodebb.package.extraPluginIds or [ ])
> +      '';

can you add an example, for me this looks a bit complicated
