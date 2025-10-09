From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: avoid duplicate X-Robots-Tag header, remove option nginx.recommendedHttpHeaders
Date: Thu, 09 Oct 2025 07:13:45 +0000
Message-ID: <449186.rc2415784398@nixpkgs.nixlore.dev>
In-Reply-To: <449186.rc2412775098@nixpkgs.nixlore.dev>
References: <449186@nixpkgs.nixlore.dev> <449186.rc2412775098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449186#discussion_r2415784398
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1536,7 +1536,6 @@ in
>              index index.php index.html /index.php$request_uri;
>              ${lib.optionalString (cfg.nginx.recommendedHttpHeaders) ''
>                add_header X-Content-Type-Options nosniff;
> -              add_header X-Robots-Tag "noindex, nofollow";

Yeah me too, I don't see a particular reason to have them optional (especially since Nextcloud will send them as well).
