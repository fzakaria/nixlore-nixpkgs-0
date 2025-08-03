From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: KVMD
Date: Sun, 03 Aug 2025 02:37:13 +0000
Message-ID: <428203.c3146927638@nixpkgs.nixlore.dev>
In-Reply-To: <428203@nixpkgs.nixlore.dev>
References: <428203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428203#issuecomment-3146927638
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@crabdancing I've been using https://github.com/Gigahawk/nixos-kvmd for on a [BliKVM PCIE](https://www.blicube.com/blikvm-v2-pcie/) quite a while now with mostly minimal issues.

See
- https://github.com/Gigahawk/nixos-config/blob/master/hosts/haro/hw-config.nix
- https://github.com/Gigahawk/nixos-config/blob/a2330c142ae6627ef28e4c58769a1194a2edc0ae/hosts/haro/configuration.nix#L33-L68

for some ideas on how to set it up

Notes:
- MSD image creation only works during initial SD image build, you can't modify it after the fact
- Basically the only thing supported is KVM over the web interface, never bothered to implement anything else (VNC, console) because I don't use it
- If you need to enable tc358743 support with 4 lanes for proper 1080p support you need to use my fork of nixos-hardware
- I haven't updated it in a while so it's quite old
