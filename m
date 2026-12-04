From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Fri, 04 Dec 2026 11:40:59 +0000
Message-ID: <552103.rc4799306507@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc4676195725@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc4676195725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4799306507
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

Adding a doc/option note is ok with me.
