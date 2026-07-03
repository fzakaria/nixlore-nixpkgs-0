From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Turn Nginx pid directive into a NixOS config option
Date: Fri, 03 Jul 2026 12:30:05 +0000
Message-ID: <470541.rc3519845576@nixpkgs.nixlore.dev>
In-Reply-To: <470541.patch.a6a395100d37@nixpkgs.nixlore.dev>
References: <470541@nixpkgs.nixlore.dev> <470541.patch.a6a395100d37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470541#discussion_r3519845576
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -805,6 +807,14 @@ in
> [...]
>        };
>  
> +      pid = mkOption {
> +        default = "/run/nginx/nginx.pid";
> +        type = types.str;
> +        description = ''
> +          Defines a file that will store the process ID of the main process.
> +        '';

Is this about being able to reference the pid file in other parts of the NixOS config?

Because I don't think we should allow non-standard places unless there's a good reason to (if so, please tell me): in my experience this will only lead to weird setups and increased support effort.
