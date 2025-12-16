From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_jellyfin-media-player_1.12.0_=E2=86=92_jell?= =?utf-8?q?yfin-desktop_2.0.0?=
Date: Tue, 16 Dec 2025 06:45:24 +0000
Message-ID: <470865.c3659073322@nixpkgs.nixlore.dev>
In-Reply-To: <470865@nixpkgs.nixlore.dev>
References: <470865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470865#issuecomment-3659073322
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, attempting to install `jellyfin-media-player` on NixOS 25.11 after allowing the insecure dependency causes Chromium to be compiled from source. On most machines, this process takes upwards of 6 hours, and is an enormous waste of electricity.

Now that v2.0.0 has released, I'll be using the unstable version of this package, but it would be excellent if the improvements were backported to 25.11, as the current situation results in errors that are extremely confusing for new users (such as myself), with workarounds that make things even worse.

However, for people who wish to continue using stable packages, you can force it to use the dependency from 25.11:

```nix
{
  config,
  pkgs,
  lib,
  ...
}:
let
  # Add the 25.05 channel declaratively
  nixos2505 = fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-25.05.tar.gz";
in
{
  nixpkgs.config = {
    packageOverrides = pkgs: {
      nixos2505 = import nixos2505 {
        config = config.nixpkgs.config;
      };
    };
  };
  environment.systemPackages = with pkgs; [
    # If we don't use jellyfin-media-player from 25.05,
    # it will compile chromium from source. AAAAAAAAAAAAAAAAAAAAA!
    nixos2505.jellyfin-media-player
  ];
}
```
