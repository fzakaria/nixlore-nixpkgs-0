From: "rsynnest" <rsynnest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commonsDaemon: 1.4.1 -> 1.5.1
Date: Sun, 08 Feb 2026 01:33:02 +0000
Message-ID: <466429.c3865904383@nixpkgs.nixlore.dev>
In-Reply-To: <466429@nixpkgs.nixlore.dev>
References: <466429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466429#issuecomment-3865904383
X-GitHub-Login: rsynnest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you wegank!

I have less time to maintain these lately, may remove myself.  
Was having trouble building without a nix environment handy.

For my own future reference, was able to test using nixos-shell with the following vm.nix
```
{ pkgs, ... }:

{
  environment.systemPackages = [
    (pkgs.commonsDaemon.overrideAttrs (old: {
      version = "1.5.1";
    }))
    (pkgs.jsvc.overrideAttrs (old: {
      version = "1.5.1";
    }))
  ];

  # Add Nix cache servers
  nix.settings.substituters = [
    "https://cache.nixos.org/"
    "https://nixpkgs-update-cache.nix-community.org/"
  ];

  # Add trusted public keys for cache servers
  nix.settings.trusted-public-keys = [
    "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    "nixpkgs-update-cache.nix-community.org-1:U8d6wiQecHUPJFSqHN9GSSmNkmdiFW7GW7WNAnHW0SM="
  ];
}

```
