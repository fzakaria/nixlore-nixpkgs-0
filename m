From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Fri, 13 Feb 2026 00:58:58 +0000
Message-ID: <485285.rc2801767851@nixpkgs.nixlore.dev>
In-Reply-To: <485285.rc2801679136@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev> <485285.rc2801679136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#discussion_r2801767851
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -178,6 +348,67 @@ in
>        };
>      };
>  
> +    warnings = lib.optional (runnersCfg.enable && !anyRunnerEnabled) ''
> +      services.n8n.taskRunners.enable is true, but both JavaScript and Python runners are disabled.
> +      Enable at least one runner or disable taskRunners.
> +    '';

I just realized by default each runner is enabled, in this case let's keep it as is.
