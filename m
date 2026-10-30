From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/reframe: fix eval error in option definition
Date: Fri, 30 Oct 2026 01:54:17 +0000
Message-ID: <580760.c6513017254@nixpkgs.nixlore.dev>
In-Reply-To: <580760@nixpkgs.nixlore.dev>
References: <580760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580760#issuecomment-6513017254
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It also produces an invalid systemd service file in the system which does nothing as it contains no ExecStart, or anything really.

This is *supposed* to make an instance of a generic service installed via `systemd.packages`. Apparently you need `overrideStrategy = "asDropin";` for that??? Which is odd, as I do remember this service mostly working when testing it... maybe I was testing a similar service with `system-manager`??????? I have no idea....

> Have you ever used or tested this program?

I'm pretty sure I've tested the module!!!! I don't have anything to confirm I did but I do remember trying it. I've definitely tested the package.

I'll make sure to do more thorough testing next time I make a service for `nixpkgs`. It's a bit annoying to do as I don't run NixOS on my main machine (I use [`system-manager`](https://github.com/numtide/system-manager)+[`home-manager`](https://github.com/nix-community/home-manager) on Pop!_OS), but we do have great infrastructure for running VMs that I can test in.
