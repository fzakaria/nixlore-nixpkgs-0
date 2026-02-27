From: "trzpiot" <trzpiot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/opencloud: config error prevents start on new install
Date: Fri, 27 Feb 2026 10:09:30 +0000
Message-ID: <485275.c3971983717@nixpkgs.nixlore.dev>
In-Reply-To: <485275@nixpkgs.nixlore.dev>
References: <485275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485275#issuecomment-3971983717
X-GitHub-Login: trzpiot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I don't have time for a deep dive, but using the variable `IDM_ADMIN_PASSWORD` instead of `INITIAL_ADMIN_PASSWORD` allows me to log in with the user `admin`[^1].

My configuration (I use a central Caddy as a reverse proxy):

```nix
{
  networking = {
    firewall.allowedTCPPorts = [
      80
      443
      9200
    ];

    hosts = {
      "XXX.XXX.XXX.XXX" = [
        "XXX.home.arpa"
      ];
    };
  };

  services.opencloud = {
    enable = true;
    url = "https://XXX.home.arpa";
    address = "0.0.0.0";
    port = 9200;

    environment = {
      PROXY_TLS = "false";
      IDM_ADMIN_PASSWORD = "XXX";
    };
  };
}
```

I hope this helps you.

[^1]: https://github.com/truenas/apps/issues/3188
