From: "Fireye04" <Fireye04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow custom, non-x11 displayManager sessions
Date: Wed, 22 Oct 2025 19:05:10 +0000
Message-ID: <454644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454644
X-GitHub-Login: Fireye04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`services.xserver.displayManager.session` seems to be the only way to add custom session files to an installation.

My greeter, [regreet](https://github.com/rharish101/ReGreet), only accesses session files from $XDG_DATA_DIRS directories, and automatically launches an x server for x11 sessions, thus any custom sessions added via this option end up launching an X server, which is less than ideal. 

More generally, users should probably have the ability to set custom non-x11 sessions anyway.

## Proposed solution

Add a `displayManager.session` adjacent option outside of the xserver options that adds session files to the nix equivalent of `/usr/share/wayland-sessions` or some alternative.

## Alternative solutions

I've unset the automatic x-session launch on regreet, as I don't run any raw x11 sessions on my personal machine, and have continued to use the provided xserver options to launch custom sessions, but this is a very imperfect solution.

One could also probably assemble custom derivations for each individual session that they would like to add, and create/ properly place each session file from within the derivation, which is significantly cleaner if also a good amount more work. 

I've attempted to use `environment.etc."greetd/environments".text` to do this as well, though, in my specific use case, regreet does not reference this file. For others this is likely a good option though, and it would likely be a good idea for regreet to respect this file as well, however I'd argue nix support for custom non-x11 session files is still a good idea despite this.


I made an issue for this on the nix repo ([here](https://github.com/NixOS/nix/issues/14325)) and was told to move it over. I wasn't sure which issue template this would fit under, so I'm happy to refactor this issue if I did something wrong. Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454644
