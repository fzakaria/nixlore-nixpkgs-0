From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 11 Jan 2026 22:03:11 +0000
Message-ID: <446307.rc2680380098@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2680380098
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -489,474 +445,419 @@ in
> [...]
> +
> +          message = "`config.services.crowdsec.settings.general.api.server.online_client.credentials_path` needs to set.";
> +        }
> +      ];
> +
> +      services.crowdsec.settings.general = rec {
>          common = {
>            daemonize = false;

running `sudo cscli notifications test http_default --debug`, I got `DEBUG the option 'daemonize' is deprecated and ignored` so I think this line can be removed
