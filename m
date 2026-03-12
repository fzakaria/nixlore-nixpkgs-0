From: "altano" <altano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/netbird: Coturn UDP entry using TLS port
Date: Thu, 12 Mar 2026 03:49:27 +0000
Message-ID: <499137.c4043730674@nixpkgs.nixlore.dev>
In-Reply-To: <499137@nixpkgs.nixlore.dev>
References: <499137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499137#issuecomment-4043730674
X-GitHub-Login: altano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And this is directly relevant to the fix, but these should probably be default values and not hard-coded ones:

https://github.com/NixOS/nixpkgs/blob/9dcb002ca1690658be4a04645215baea8b95f31d/nixos/modules/services/networking/netbird/server.nix#L58-L59

should be

```nix
        turnDomain = mkDefault cfg.domain;
        turnPort = mkDefault config.services.coturn.listening-port;
```
