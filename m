From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/limesurvey: nginx support
Date: Sun, 05 Oct 2025 19:25:59 +0000
Message-ID: <448680.rc2404629109@nixpkgs.nixlore.dev>
In-Reply-To: <448680.rc2404519683@nixpkgs.nixlore.dev>
References: <448680@nixpkgs.nixlore.dev> <448680.rc2404519683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448680#discussion_r2404629109
X-GitHub-Login: mweinelt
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

Was here before this change. I'd say this is so everything works once it is reachable and no 502 is shown until everything is ready?
