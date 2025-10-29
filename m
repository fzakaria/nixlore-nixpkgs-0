From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tailscale: `tailscaled-autoconnect.service` prevents `multi-user.target` from reaching "active" state when server errors
Date: Wed, 29 Oct 2025 15:20:26 +0000
Message-ID: <430756.c3462193557@nixpkgs.nixlore.dev>
In-Reply-To: <430756@nixpkgs.nixlore.dev>
References: <430756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430756#issuecomment-3462193557
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  use cases where tailscaled-autoconnect.service should block for more than a few seconds

- the machine has an auth key but needs to be approved in the admin console manually
- joining a new wifi, allowing time to enter the password

---

The service might  be better suited to move from `multi-user.target` to `network-online`.  I've been using this on my servers,  you might try it on your laptop.  It should let the desktop start while waiting for tailscale in the background without fiddling with `TimeoutStartSec`.

```nix
    systemd.services.tailscaled-autoconnect = {
      after = lib.mkForce [
        "network-online.target"
        "tailscaled.service"
      ];
      wantedBy = lib.mkForce [ "network-online.target" ];
      wants = lib.mkForce [
        "network-online.target"
        "tailscaled.service"
      ];
    };
```
