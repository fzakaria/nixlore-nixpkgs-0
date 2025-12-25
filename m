From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: handle _FILE env variables with systemd's LoadCredential
Date: Thu, 25 Dec 2025 16:40:06 +0000
Message-ID: <460626.rc2647157160@nixpkgs.nixlore.dev>
In-Reply-To: <460626.rc2646891975@nixpkgs.nixlore.dev>
References: <460626@nixpkgs.nixlore.dev> <460626.rc2646891975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460626#discussion_r2647157160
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

IMO, this creates friction and confustion for n8n users that simply want to follow the n8n documentation.
For example, as per the n8n documentation, `N8N_ENCRYPTION_KEY` is also a valid env variable but expects a key directly instead of a file.

As an end user of this module, I simply want to follow n8n's documentation, and have _FILE variables work like any other variables.

The fact that it actually creates permission issues that we need to handle through systemd credentials is an implementation detail imo.

What do you think?
