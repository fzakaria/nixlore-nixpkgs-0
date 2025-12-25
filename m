From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: handle _FILE env variables with systemd's LoadCredential
Date: Thu, 25 Dec 2025 17:42:06 +0000
Message-ID: <460626.rc2647186713@nixpkgs.nixlore.dev>
In-Reply-To: <460626.rc2646891975@nixpkgs.nixlore.dev>
References: <460626@nixpkgs.nixlore.dev> <460626.rc2646891975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460626#discussion_r2647186713
X-GitHub-Login: gepbird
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

That's a valid reason, I see this in the docs:
> You can add _FILE to individual variables to provide their configuration in a separate file. Refer to [Keeping sensitive data in separate files](https://docs.n8n.io/hosting/configuration/configuration-methods/#keeping-sensitive-data-in-separate-files) for more details.

In the example module I linked it basically does the same, for example `credentials.BAR` will get translated to `environment.BAR_FILE`, which is not obvious without reading the nix implementation.

I'll leave the decision to you, I'm also happy with putting everything in `environment` as it is right now, just threw this idea in as I've seen it being used in other modules :)
