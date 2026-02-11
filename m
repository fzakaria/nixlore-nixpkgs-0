From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: 1.0.4 -> 1.3.1-1, modify module
Date: Wed, 11 Feb 2026 17:23:39 +0000
Message-ID: <478196.rc2794538326@nixpkgs.nixlore.dev>
In-Reply-To: <478196.patch.63866146ae7f@nixpkgs.nixlore.dev>
References: <478196@nixpkgs.nixlore.dev> <478196.patch.63866146ae7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478196#discussion_r2794538326
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tetrd.nix b/nixos/modules/services/networking/tetrd.nix
> @@ -6,23 +6,26 @@
> [...]
>        services.tetrd = {
> -        description = pkgs.tetrd.meta.description;
> +        description = config.services.tetrd.package.meta.description;
>          wantedBy = [ "multi-user.target" ];
>  
>          serviceConfig = {
> -          ExecStart = "${pkgs.tetrd}/opt/Tetrd/bin/tetrd";
> +          ExecStart = "${config.services.tetrd.package}/opt/Tetrd/bin/tetrd";

```suggestion
          ExecStart = "${cfg.package}/opt/Tetrd/bin/tetrd";
```
