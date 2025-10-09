From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: avoid duplicate X-Robots-Tag header, remove option nginx.recommendedHttpHeaders
Date: Thu, 09 Oct 2025 05:38:42 +0000
Message-ID: <449186.rc2415620917@nixpkgs.nixlore.dev>
In-Reply-To: <449186.rc2412775098@nixpkgs.nixlore.dev>
References: <449186@nixpkgs.nixlore.dev> <449186.rc2412775098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449186#discussion_r2415620917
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

But upstream recommends it in the same place as the other headers: https://docs.nextcloud.com/server/stable/admin_manual/installation/harden_server.html#serve-security-related-headers-by-the-web-server
I'm fine with getting rid of `recommendedHttpHeaders` completely.
