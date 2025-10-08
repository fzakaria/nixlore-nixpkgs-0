From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: avoid duplicate X-Robots-Tag header, remove option nginx.recommendedHttpHeaders
Date: Wed, 08 Oct 2025 06:54:01 +0000
Message-ID: <449186.rc2412775098@nixpkgs.nixlore.dev>
In-Reply-To: <449186.patch.ed6fed341027@nixpkgs.nixlore.dev>
References: <449186@nixpkgs.nixlore.dev> <449186.patch.ed6fed341027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449186#discussion_r2412775098
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1536,7 +1536,6 @@ in
>              index index.php index.html /index.php$request_uri;
>              ${lib.optionalString (cfg.nginx.recommendedHttpHeaders) ''
>                add_header X-Content-Type-Options nosniff;
> -              add_header X-Robots-Tag "noindex, nofollow";

Why did this line have to be moved?
