From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Mon, 16 Feb 2026 14:04:00 +0000
Message-ID: <485285.rc2812593607@nixpkgs.nixlore.dev>
In-Reply-To: <485285.rc2801755694@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev> <485285.rc2801755694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#discussion_r2812593607
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -178,6 +348,67 @@ in
> [...]
> +      description = "n8n task runner";
> +      after = [ "n8n.service" ];
> +      requires = [ "n8n.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment =
> +        runnersEnv.regular
> +        // {
> +          N8N_RUNNERS_CONFIG_PATH = launcherConfigFile;

Okay, I did, however I'm not sure what the `defaultText` should be in such cases 🤔
