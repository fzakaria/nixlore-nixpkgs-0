From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librespeed: init
Date: Wed, 08 Oct 2025 13:25:39 +0000
Message-ID: <448889.rc2413858120@nixpkgs.nixlore.dev>
In-Reply-To: <448889.rc2409189088@nixpkgs.nixlore.dev>
References: <448889@nixpkgs.nixlore.dev> <448889.rc2409189088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448889#discussion_r2413858120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
> @@ -0,0 +1,446 @@
> [...]
> +          locations = {
> +            "/".root = librespeedAssets;
> +            "= /servers.json".return = "200 '${builtins.toJSON cfg.frontend.servers}'";
> +            "/backend/" = {
> +              proxyPass = "http://127.0.0.1:${toString cfg.settings.listen_port}/backend/";
> +              extraConfig = # nginx
> +                ''
> +                  brotli off;

That is indeed a problem 😅 We actually need to turn this off, as otherwise the compression ratio throws off the upload speed. For example, we saw a 10x over our real upload speed.

Maybe we can check services.nginx.additionalModules for brotli and zstd and then turn them off? I think about it.
