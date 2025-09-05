From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email: fix build
Date: Fri, 05 Sep 2025 08:36:44 +0000
Message-ID: <437305.c3257543351@nixpkgs.nixlore.dev>
In-Reply-To: <437305@nixpkgs.nixlore.dev>
References: <437305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437305#issuecomment-3257543351
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For everyone waiting for this to be merged, you can use an overlay on nixpkgs and fix the version of rss2email to the stable channel for example like so:
```
{
  config,
  pkgs,
  lib,
  ...
}:
let
  stable = import <nixos-25.05> { config = config.nixpkgs.config; };
in
{
  nixpkgs.overlays = [
    (final: prev: {
      rss2email = stable.rss2email;
    })
  ];
  services.rss2email = {
    ...
  };
}
```
This assumes you have a channel called "nixos-25.05" set up.
