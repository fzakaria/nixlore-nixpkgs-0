From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 21 Dec 2025 23:42:19 +0000
Message-ID: <446307.c3679738439@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3679738439
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

God damn it. That took a while https://tornaxo7.de/emojis/sadge.png

Alright. Now after testing, if I add the following changes to one of my `nixosConfiguration`s:
```nix
{...}: {
  disabledModules = [ "services/security/crowdsec.nix" ];

  imports = [
    ./crowdsec.nix
  ];

  config = {
    services.crowdsec.enable;
  };
}
```
Crowdsec starts with (almost) no problems on my machine.
The only error I'm getting now is:
```
level=error msg="unable to open GeoLite2-City.mmdb : open /var/lib/crowdsec/GeoLite2-City.mmdb: no such file or directory"
```
but I think this is fine...
