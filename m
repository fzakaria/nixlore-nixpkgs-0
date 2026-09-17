From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Thu, 17 Sep 2026 17:52:51 +0000
Message-ID: <541149.rc4039887412@nixpkgs.nixlore.dev>
In-Reply-To: <541149.rc4026601225@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev> <541149.rc4026601225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#discussion_r4039887412
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
> @@ -118,9 +136,20 @@ in
> [...]
> +
>          Restart = "on-failure";
> -        ExecStart = "${pkgs.syncthing-relay}/bin/strelaysrv ${concatStringsSep " " relayOptions}";
>        };
> +
> +      script = ''
> +        ${pkgs.syncthing-relay}/bin/strelaysrv \
> +          ${optionalString (cfg.token != null) ''-token="$(cat $CREDENTIALS_DIRECTORY/token)"''} \

I have now [opened an issue](https://github.com/syncthing/syncthing/issues/10888). However I would like to clarify, in case people are not familiar with Syncthing Relays. Relays are pretty simple/dumb when compared to the main Syncthing program (the whole Relay implementation is just [6 Go files](https://github.com/syncthing/syncthing/tree/bb19c017ae672b766338e21ab8c4d8ef6024fae3/cmd/strelaysrv)). [Relays simply offer a way to transmit E2E data when devices cannot connect directly](https://docs.syncthing.net/users/relaying.html#security):

> The connection between two devices is still end to end encrypted, the relay only retransmits the encrypted data much like a router. However, a device must register with a relay in order to be reachable over that relay, so the relay knows your IP and device ID. In that respect it is similar to a discovery server. The relay operator can see the amount of traffic flowing between devices.

So gaining access to the Syncthing relay token only allows someone to configure their Syncthing programs to use that relay to transmit E2E data between their devices when a direct connection between them is not available.
