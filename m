From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon-firewall: Add a module to firewall FODs
Date: Wed, 10 Dec 2025 17:05:29 +0000
Message-ID: <464613.c3638093484@nixpkgs.nixlore.dev>
In-Reply-To: <464613@nixpkgs.nixlore.dev>
References: <464613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464613#issuecomment-3638093484
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with this config. So far so good:
```nix
{
  nix.firewall = {
    enable = true;
    allowedTCPPorts = [
      22 # SSH (for git+ssh:// URLs)
      80 # HTTP
      443 # HTTPS
    ];
    allowedUDPPorts = [
      53 # DNS
      443 # QUIC/HTTP3
    ];
  };
}
```
