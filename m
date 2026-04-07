From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp : tunnel does not work with 2026.1.150.0
Date: Tue, 07 Apr 2026 12:04:06 +0000
Message-ID: <504119.c4198807054@nixpkgs.nixlore.dev>
In-Reply-To: <504119@nixpkgs.nixlore.dev>
References: <504119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504119#issuecomment-4198807054
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try setting this option:
> 
> networking.firewall.checkReversePath = "loose";
> and see if it works. I had the same problem and this fixed it for me.

Yup, that works. Shouldn't we add this to the `services.cloudflare-warp` module? Other VPN modules also do this:

https://github.com/NixOS/nixpkgs/blob/68d8aa3d661f0e6bd5862291b5bb263b2a6595c9/nixos/modules/services/networking/speedify.nix#L27

https://github.com/NixOS/nixpkgs/blob/68d8aa3d661f0e6bd5862291b5bb263b2a6595c9/nixos/modules/services/networking/ivpn.nix#L32
