From: "MaxMatti" <MaxMatti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_claude-code_0.2.109_=E2=86=92_1.0.69?=
Date: Mon, 25 Aug 2025 20:11:37 +0000
Message-ID: <431974.c3221597979@nixpkgs.nixlore.dev>
In-Reply-To: <431974@nixpkgs.nixlore.dev>
References: <431974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431974#issuecomment-3221597979
X-GitHub-Login: MaxMatti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just ran into this, very old version in 25.05 and had to figure out how to use a flake to get unstable…
@ktechmidas

You don't need flakes for that. Update the beginning of your configuration.nix to look like this:
```
{ config, pkgs, ... }:
let
  unstable = import <nixos-unstable> {
    config.allowUnfree = true;
  };
in
{
```
And then in your package list you can just put `unstable.claude-code` or whichever package you want to use.
