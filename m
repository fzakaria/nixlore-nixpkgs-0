From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matterjs-server: too strict systemd isolation for pings
Date: Mon, 02 Nov 2026 03:24:53 +0000
Message-ID: <582072.c6568293839@nixpkgs.nixlore.dev>
In-Reply-To: <582072@nixpkgs.nixlore.dev>
References: <582072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582072#issuecomment-6568293839
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding
```nix
{
  systemd.services."matterjs-server" = {
    path = [ pkgs.iputils ]; # was missing from PATH
    serviceConfig = {
      AmbientCapabilities = "CAP_NET_RAW";
      CapabilityBoundingSet = "CAP_NET_RAW";
      SystemCallFilter = "capset setuid"; # upstream service removes @privileged, needed for CAP_NET_RAW for ping
    };
  };
}
```
seems to me to be the smallest loosening of the isolation that still allows pings (tested in my config with the same node and same Home Assistant and matterjs-server setup).
