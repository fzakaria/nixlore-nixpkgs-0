From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/limesurvey: nginx support
Date: Sun, 05 Oct 2025 14:49:57 +0000
Message-ID: <448680.rc2404519683@nixpkgs.nixlore.dev>
In-Reply-To: <448680.patch.4d28f658ba21@nixpkgs.nixlore.dev>
References: <448680@nixpkgs.nixlore.dev> <448680.patch.4d28f658ba21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448680#discussion_r2404519683
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
> @@ -441,15 +411,118 @@ in
> [...]
> +                Options -Indexes
> +                DirectoryIndex index.php
> +              </Directory>
> +            '';
> +          }
> +        ];
> +      };
> +      systemd.services.httpd.after =

This looks a bit suss to me. Why do we need to delay the webserver start after the db?
