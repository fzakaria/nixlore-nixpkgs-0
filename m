From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: avoid duplicate X-Robots-Tag header, remove option nginx.recommendedHttpHeaders
Date: Thu, 09 Oct 2025 07:55:56 +0000
Message-ID: <449186.rc2415893347@nixpkgs.nixlore.dev>
In-Reply-To: <449186.patch.ed6fed341027@nixpkgs.nixlore.dev>
References: <449186@nixpkgs.nixlore.dev> <449186.patch.ed6fed341027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449186#discussion_r2415893347
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1534,19 +1532,19 @@ in
> [...]
>              ${lib.optionalString (cfg.https) ''
>                add_header Strict-Transport-Security "max-age=${toString cfg.nginx.hstsMaxAge}; includeSubDomains" always;
>              ''}
>              client_max_body_size ${cfg.maxUploadSize};
>              fastcgi_buffers 64 4K;
>              fastcgi_hide_header X-Powered-By;
> +            # mirror upstream htaccess file https://github.com/nextcloud/server/blob/v32.0.0/.htaccess#L40-L41
> +            fastcgi_hide_header X-Robots-Tag;

This should include the other headers which are removed in the .htaccess
