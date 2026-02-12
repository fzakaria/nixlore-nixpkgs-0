From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Thu, 12 Feb 2026 23:43:44 +0000
Message-ID: <485285.rc2801570309@nixpkgs.nixlore.dev>
In-Reply-To: <485285.patch.f8ec773b6058@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev> <485285.patch.f8ec773b6058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#discussion_r2801570309
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -147,6 +313,10 @@ in
>          // lib.optionalAttrs (cfg.customNodes != [ ]) {
>            N8N_CUSTOM_EXTENSIONS = toString customNodesDir;
>          }
> +        // lib.optionalAttrs anyRunnerEnabled {
> +          N8N_RUNNERS_ENABLED = "true";

Logs from your `container.nix` config:

> Feb 13 00:42:20 n8n n8n[261]: There is a deprecation related to your environment variables. Please take the recommended actions to update your configuration:
Feb 13 00:42:20 n8n n8n[261]:  - N8N_RUNNERS_ENABLED -> Remove this environment variable; it is no longer needed.

I can't find this deprecation in the docs, at least on https://docs.n8n.io/hosting/configuration/environment-variables/task-runners. I'm guessing it hasn't been updated yet or I just haven't searched enough.
