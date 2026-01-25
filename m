From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/adguardhome: config corrupted on restart when blocking disabled
Date: Sun, 25 Jan 2026 21:00:16 +0000
Message-ID: <483743.c3797229977@nixpkgs.nixlore.dev>
In-Reply-To: <483743@nixpkgs.nixlore.dev>
References: <483743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483743#issuecomment-3797229977
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you accept Unbound as a replacement for the time being?

Unbound is a recursive DNS resolver and iirc it's actually used in production. I've had many issues with adguard and I couldn't be any happier after switching to Unbound.

I run Unbound on localhost for each of my machines, and I use something similar to this snippet:

```nix
{ lib, pkgs, ... }:
let
  parseLocalZone =
    dnsFile:
    let
      matchLine =
        line:
        let
          match = lib.match "local-zone: \"([a-zA-Z0-9.-]+)\" ([a-z_]+)" line;
        in
        lib.optional (match != null) "\"${lib.elemAt match 0}\" ${lib.elemAt match 1}";
    in
    (lib.concatMap matchLine (lib.splitString "\n" (builtins.readFile dnsFile)));
in
{
  services.unbound = {
    enable = true;
    settings = {
      server = {
        interface = [
          "127.0.0.1"
          "::1"
        ];

        harden-glue = true;
        harden-dnssec-stripped = true;
        use-caps-for-id = false;
        prefetch = true;
        prefer-ip4 = true;
        edns-buffer-size = 1232;

        hide-identity = true;
        hide-version = true;
      };

      local-zone = parseLocalZone ./unbound;
    };
  };
}
```

I have OISD in the same folder as the code where it's placed in.

You might want to change some settings if you don't plan on using this locally on your machine and instead have it deployed so the entire network can make use of the service
