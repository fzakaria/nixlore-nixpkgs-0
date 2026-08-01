From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Sat, 01 Aug 2026 13:38:09 +0000
Message-ID: <541149.rc3695713343@nixpkgs.nixlore.dev>
In-Reply-To: <541149.rc3666977730@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev> <541149.rc3666977730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#discussion_r3695713343
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
> @@ -48,20 +60,26 @@ in
> [...]
> +      type = types.nullOr types.port;
>        default = 22070;
>        description = ''
>          Port to listen on for serving the relay status API. This port should be
>          added to `networking.firewall.allowedTCPPorts`.
> +
> +        Set `statusPort` and `statusListenAddress` to `null` to disable the
> +        status API.

> Before making the change I searched for `"{option}"` in the Nixpkgs repository and found an example of a module referring to a "local" option, [kdeconnect](https://github.com/NixOS/nixpkgs/blob/63f0192dda2d7886919057e1c2ff8b613de838e9/nixos/modules/programs/kdeconnect.nix#L14). You can check the rendered in [NixOS Search](https://search.nixos.org/options?channel=26.05&query=programs.kdeconnect.enable&type=options#show=option%253Aprograms.kdeconnect.enable).

The current state should be fine then.

> As an aside, let me know if there's a way to generate the HTML pages/documentation locally. I assume there has to be, but I must be using the wrong keywords when searching.

I remember using the Nixpkgs documentation implementation as reference at some point, but I forgot where it is and how to run it locally.
