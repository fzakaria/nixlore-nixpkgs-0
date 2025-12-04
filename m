From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pulseaudio: add tcp.{port,openFirewall} options
Date: Thu, 04 Dec 2025 15:06:27 +0000
Message-ID: <466504.rc2589450188@nixpkgs.nixlore.dev>
In-Reply-To: <466504.patch.1c77ea5916d4@nixpkgs.nixlore.dev>
References: <466504@nixpkgs.nixlore.dev> <466504.patch.1c77ea5916d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466504#discussion_r2589450188
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/pulseaudio.nix b/nixos/modules/services/audio/pulseaudio.nix
> @@ -280,6 +294,11 @@ in
>          services.avahi.publish.enable = true;
>          services.avahi.publish.userServices = true;
>        })
> +      (lib.mkIf cfg.tcp.openFirewall {
> +        networking.firewall.allowedTCPPorts =
> +          assert !(isNull cfg.tcp.port);

Sorry, I didn't chech this before. Assertions are usually listed separately in module systems. search `assertions` for examples
