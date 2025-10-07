From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librespeed: init
Date: Tue, 07 Oct 2025 02:47:20 +0000
Message-ID: <448889.rc2409189088@nixpkgs.nixlore.dev>
In-Reply-To: <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
References: <448889@nixpkgs.nixlore.dev> <448889.patch.b17ca19e8fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448889#discussion_r2409189088
X-GitHub-Login: jfly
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

This causes nginx to crash for me with:

```
nginx: [emerg] unknown directive "brotli" in /nix/store/gh27849ccnmai77vd20iyp6hsb4fzmaz-nginx.conf:715
```

This problem goes away if I enable `services.nginx.recommendedBrotliSettings`.
