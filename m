From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird-relay: init module
Date: Wed, 09 Sep 2026 12:04:00 +0000
Message-ID: <559588.rc3968105912@nixpkgs.nixlore.dev>
In-Reply-To: <559588.rc3967349221@nixpkgs.nixlore.dev>
References: <559588@nixpkgs.nixlore.dev> <559588.rc3967349221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559588#discussion_r3968105912
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/netbird-relay.nix b/nixos/modules/services/networking/netbird/netbird-relay.nix
> @@ -0,0 +1,237 @@
> [...]
> +    environmentFile = lib.mkOption {
> +      type = types.nullOr types.externalPath;
> +      default = null;
> +      description = ''
> +        Path (as string) to an EnvironmentFile with the netbird relay environment variables.
> +        You can find all the variables under [Relay runtime env variables](https://docs.netbird.io/selfhosted/environment-variables#runtime-variables-2).
> +
> +        WARNING: Not used by openFirewall, nor systemd hardening

It means that the information from the environmentFile is not used to open the firewall, nor to set some configs in systemd. So it's the operator responsibility to change those things. I can try to express it better
