From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 30 Nov 2026 09:30:53 +0000
Message-ID: <552103.rc4737178171@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4676195725@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4676195725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4737178171
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/default.nix b/nixos/modules/services/mail/stalwart/default.nix
> @@ -0,0 +1,455 @@
> [...]
> +          parsePorts =
> +            listeners:
> +            let
> +              parseAddresses = listeners: lib.flatten (lib.mapAttrsToList (name: value: value.bind) listeners);
> +              splitAddress = addr: lib.splitString ":" addr;
> +              extractPort = addr: lib.toInt (builtins.foldl' (a: b: b) "" (splitAddress addr));
> +            in
> +            map (address: extractPort address) (parseAddresses listeners);

hmm. perhaps it could be reasonable to limit `openFirewall` to the ports declared in the config for `services.stalwart` and explicitly (via docs in the option) mention that it does not cover ports declared in `services.stalwart.provision`? in an ideal world we could keep `NetworkListener`s, but alas, parsing ports from an address is difficult
