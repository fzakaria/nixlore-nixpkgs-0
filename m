From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: handle _FILE env variables with systemd's LoadCredential
Date: Thu, 25 Dec 2025 11:36:12 +0000
Message-ID: <460626.rc2646891975@nixpkgs.nixlore.dev>
In-Reply-To: <460626.patch.6ef54c585b8a@nixpkgs.nixlore.dev>
References: <460626@nixpkgs.nixlore.dev> <460626.patch.6ef54c585b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460626#discussion_r2646891975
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

Maybe we can create a separate option specifically to environment variables loaded from files, it would simplify the module logic a little and may be easier for the user to understand.
Example: [module](https://github.com/NixOS/nixpkgs/blob/19fa397c56060f6769f3a7a0870ddfb161aeba46/nixos/modules/services/web-apps/librechat.nix#L50-L61), [test](https://github.com/NixOS/nixpkgs/blob/19fa397c56060f6769f3a7a0870ddfb161aeba46/nixos/tests/librechat.nix#L27-L33).

```suggestion
        environment.WEBHOOK_URL = WEBHOOK_URL = webhookUrl;
        credentials.N8N_ENCRYPTION_KEY = secretFile;
```
