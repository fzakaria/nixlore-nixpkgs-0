From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: add openFirewall option
Date: Mon, 16 Mar 2026 23:06:15 +0000
Message-ID: <500388.rc2943480879@nixpkgs.nixlore.dev>
In-Reply-To: <500388.rc2943009733@nixpkgs.nixlore.dev>
References: <500388@nixpkgs.nixlore.dev> <500388.rc2943009733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500388#discussion_r2943480879
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -392,6 +400,8 @@ in
>          isSystemUser = true;
>        };
>      };
> +
> +    networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.settings.server.port ]; };

this assertion should fix this (add inside `config`):

```nix
assertions = [
  {
    assertion = cfg.openFirewall -> cfg.settings ? server.port;
    message = "services.searx.settings.server.port must be set when openFirewall is enabled.";
  }
];
```
