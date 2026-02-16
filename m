From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Mon, 16 Feb 2026 14:03:00 +0000
Message-ID: <485285.rc2812588894@nixpkgs.nixlore.dev>
In-Reply-To: <485285.rc2801776669@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev> <485285.rc2801776669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#discussion_r2812588894
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -178,6 +348,67 @@ in
> [...]
> +    '';
> +
> +    # We set the defaults here to ease adding attributes
> +    services.n8n.taskRunners.runners = {
> +      javascript = lib.mapAttrs (_: lib.mkDefault) {
> +        enable = true;
> +        command = lib.getExe' cfg.package "n8n-task-runner";
> +        healthCheckPort = 5681;

The healthcheck is used by the task-runner launcher. I don't think it's meant to be used elsewhere.
