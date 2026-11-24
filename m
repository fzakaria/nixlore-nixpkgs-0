From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Tue, 24 Nov 2026 06:12:58 +0000
Message-ID: <552103.rc4676195725@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4676195725
X-GitHub-Login: azahi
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

This does not take into account localhost binds. Example:
```nix
# ...
          NetworkListener = {
            reconcile = true;
            match = [ "name" ];
            objects = {
              network-listener-http = {
                name = "http";
                protocol = "http";
                bind = [ "127.0.0.1:2580" ];
                useTls = false;
                implicitTls = true;
              };
# ...
```

Port `2580` will be open despite not being accessible from outside.
