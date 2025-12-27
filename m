From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: handle _FILE env variables with systemd's LoadCredential
Date: Sat, 27 Dec 2025 11:24:26 +0000
Message-ID: <460626.rc2649093582@nixpkgs.nixlore.dev>
In-Reply-To: <460626.rc2646891975@nixpkgs.nixlore.dev>
References: <460626@nixpkgs.nixlore.dev> <460626.rc2646891975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460626#discussion_r2649093582
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/n8n.nix b/nixos/tests/n8n.nix
> @@ -10,23 +12,32 @@ in
> [...]
> +
>        services.n8n = {
>          enable = true;
> -        environment.WEBHOOK_URL = webhookUrl;
> +        environment = {
> +          WEBHOOK_URL = webhookUrl;
> +          N8N_ENCRYPTION_KEY_FILE = "/etc/${secretFile}";
> +        };

Alright, I've left it like that.
