From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tuwunel: added environmentFile option
Date: Mon, 25 May 2026 21:34:00 +0000
Message-ID: <521402.rc3300034890@nixpkgs.nixlore.dev>
In-Reply-To: <521402.patch.e21e664067a8@nixpkgs.nixlore.dev>
References: <521402@nixpkgs.nixlore.dev> <521402.patch.e21e664067a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521402#discussion_r3300034890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
> @@ -255,6 +268,9 @@ in
>          ExecStart = lib.getExe cfg.package;
>          Restart = "on-failure";
>          RestartSec = 10;
> +      }
> +      // lib.optionalAttrs (cfg.secretFile != null) {
> +        EnvironmentFile = cfg.secretFile;
>        };

```suggestion
        EnvironmentFile = lib.mkIf (cfg.secretFile != null) cfg.secretFile;
      };
```
