From: "carterjandrew" <carterjandrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tailscale: tailscaled-set does not run on nixos-rebuild switch
Date: Tue, 08 Dec 2026 15:50:10 +0000
Message-ID: <570148.c7522424925@nixpkgs.nixlore.dev>
In-Reply-To: <570148@nixpkgs.nixlore.dev>
References: <570148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570148#issuecomment-7522424925
X-GitHub-Login: carterjandrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! I'm a random who's interested in contributing to NixPkgs. I've got some experience with Tailscale, writing flakes, and the NixOS community. Any chance this would be a good first issue?

I've been advised by LLMs that adding `multi-user.target` to the `after` and `wantedBy` arguments for the `tailscaled-set.service`. After doing some research, this seems reasonable to me. But I would be interested to hear thoughts. 

The above solution had a downside: if some service has a dependency on `tailscaled-set` and that want's `multi-user.target` to happen after it, it would make a circular ordering sequence. *This issue exists right now for `tailscale-serve.service`* it has:
```nix
description = "Tailscale Serve Configuration";
                                               
after = [
  "tailscaled.service"
  "tailscaled-autoconnect.service"
  "tailscaled-set.service"
];
wants = [ "tailscaled.service" ];
wantedBy = [ "multi-user.target" ];
```
Right now. But I think this itself could cause the same bug trying to be fixed in #566155, so maybe this could also be worth fixing?
