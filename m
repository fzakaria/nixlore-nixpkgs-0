From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Mon, 16 Feb 2026 14:05:34 +0000
Message-ID: <485285.rc2812600881@nixpkgs.nixlore.dev>
In-Reply-To: <485285.rc2801743448@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev> <485285.rc2801743448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#discussion_r2812600881
X-GitHub-Login: sweenu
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

Okay, I did it.
I also did for N8N_CUSTOM_EXTENSIONS but I'm not sure what `defaultText` should be instead of using the internal `customNodesDir` variable.
