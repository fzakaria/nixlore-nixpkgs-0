From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Fri, 13 Feb 2026 00:49:22 +0000
Message-ID: <485285.rc2801743448@nixpkgs.nixlore.dev>
In-Reply-To: <485285.patch.f8ec773b6058@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev> <485285.patch.f8ec773b6058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#discussion_r2801743448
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
> +          N8N_RUNNERS_MODE = "external";

Nit: what about declaring this at the options instead? You can set `readOnly = true` so it can't be changed and/or `internal = true` for not displaying it in docs, NixOS options search.
Currently this would shadow the user set environment variable. I don't think realistically it would cause issues, but it looks slightly incorrect.
