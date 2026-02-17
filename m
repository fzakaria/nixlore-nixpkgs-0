From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Tue, 17 Feb 2026 10:17:43 +0000
Message-ID: <485285.rc2816146961@nixpkgs.nixlore.dev>
In-Reply-To: <485285.rc2801752651@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev> <485285.rc2801752651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#discussion_r2816146961
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -178,6 +348,67 @@ in
> [...]
> +        healthCheckPort = 5681;
> +      };
> +      python = lib.mapAttrs (_: lib.mkDefault) {
> +        enable = true;
> +        command = lib.getExe' cfg.package "n8n-task-runner-python";
> +        healthCheckPort = 5682;
> +      };
> +    };

That makes sense. Adding conditionals like `default = if x == "javascript" then 5681 else 5682` is uglier, same with duplicating all the options I think. Let's just stick to the current solution.
