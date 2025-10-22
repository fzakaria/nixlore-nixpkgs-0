From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/iwd: Recreate interfaces by default (revert deviation from upstream default)
Date: Wed, 22 Oct 2025 19:41:45 +0000
Message-ID: <454655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454655
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iwd defaults to recreating WiFi interfaces on startup for a number of reasons. The rationale is explained in detail in the [iwd wiki page on interface lifecycles](https://archive.kernel.org/oldwiki/iwd.wiki.kernel.org/interface_lifecycle.html). Among other things, this ensures that iwd "doesn't need to worry what state a given interface was in before IWD started using it as it only has to deal with freshly created interfaces".

In NixOS, we have been deviating from this upstream default by disabling interface recreation since #141877. The PR mentions issues with race conditions regarding interface renaming, but to my knowledge these have long been fixed. I've personally been using iwd with the upstream defaults (i.e. with interface recreation enabled) for the last few years without any issues. The setting is still present currently:
https://github.com/NixOS/nixpkgs/blob/7a4ad371b14f245875a9364947c6ac4ea8384fa1/nixos/modules/services/networking/iwd.nix#L24-L26

However, the rationale that "without DefaultInterface, sometimes wlan0 simply goes AWOL with NetworkManager" has weak support imo since no concrete bug is linked. The included link is dead by the way, but the linked page is the same as the one I linked above.

As the option name implies, disabling the interface recreation is considered a driver quirk. The man page describes it as "Do not allow iwd to destroy / recreate wireless  interfaces  at startup, including default interfaces.  Enable this behavior if  your  wireless  card  driver is buggy or does not allow such an operation, or if you do not want iwd to manage netdevs for  another reason.  For most users with an upstream driver it should be safe to omit/disable this setting."

IMO enabling this driver quirk globally is not a good idea. In fact, it recently seems to have caused issues like #439914.

I haven't got the time to create a PR yet, but I'd suggest removing the driver quirk setting by removing it for new state versions, and perhaps adding a warning for older state versions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454655
