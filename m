From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tailscale: `tailscaled-autoconnect.service` prevents `multi-user.target` from reaching "active" state when server errors
Date: Fri, 15 Aug 2025 10:05:39 +0000
Message-ID: <430756.c3191154949@nixpkgs.nixlore.dev>
In-Reply-To: <430756@nixpkgs.nixlore.dev>
References: <430756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430756#issuecomment-3191154949
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this with nixos containers - basically it seems the veth interface pair doesn't get activated until the container's start job on the host finishes. It never will finish since the autoconnect job will hold off reaching multi-user.target which the start job on the host watches (I think).

My workaround for now is to do 
```nix
      systemd.services.tailscaled-autoconnect.serviceConfig.Type = lib.mkForce "simple";
```

This makes systemd mark the service as succeeded immediately after spawning the launch script, which bypasses the wait.
