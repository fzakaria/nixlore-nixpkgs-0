From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Fri, 13 Feb 2026 01:03:26 +0000
Message-ID: <485285.rc2801776669@nixpkgs.nixlore.dev>
In-Reply-To: <485285.patch.f8ec773b6058@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev> <485285.patch.f8ec773b6058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#discussion_r2801776669
X-GitHub-Login: gepbird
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

How can I access the healthcheck? I tried `curl http://localhost:5681` but there was no server on it.
Also, should we open all healthcheck ports with `services.n8n.openFirewall = true`?
