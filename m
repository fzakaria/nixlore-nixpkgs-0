From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bird: start bird after network.target
Date: Fri, 17 Apr 2026 12:44:54 +0000
Message-ID: <510865.c4268072537@nixpkgs.nixlore.dev>
In-Reply-To: <510865@nixpkgs.nixlore.dev>
References: <510865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510865#issuecomment-4268072537
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iirc if you have a interface with static address and a static route to reach the peer, but all routes come from bird, the state for that link will still be routable so it doesn't necessary block network-online.target?

or we can switch to network.target (frr and gobgpd both have this)?

https://github.com/NixOS/nixpkgs/blob/4bd9165a9165d7b5e33ae57f3eecbcb28fb231c9/nixos/modules/services/networking/frr.nix#L283

https://github.com/NixOS/nixpkgs/blob/1766437c5509f444c1b15331e82b8b6a9b967000/nixos/modules/services/networking/gobgpd.nix#L55
