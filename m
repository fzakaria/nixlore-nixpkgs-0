From: "Aurelian-Shuttleworth" <Aurelian-Shuttleworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Sun, 18 Oct 2026 16:49:06 +0000
Message-ID: <528908.c6252507260@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-6252507260
X-GitHub-Login: Aurelian-Shuttleworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Disclosure: I used AI (Claude) to help diagnose, test, and write this up. Everything below ran on my own hardware and I checked the outputs; logs are unedited.

Tested this PR's mechanism on a Steam Deck LCD running Jovian-NixOS, kernel 7.2.7-valve2 (Valve's fork), cfg80211=m, REQUIRE_SIGNED_REGDB=y, USE_KERNEL_REGDB_KEYS=y. My use case is Steam Frame 6 GHz streaming: the dongle (Realtek RTL8852CU) joins the headset's own hotspot, and with regdom at 00 the 6 GHz band is PASSIVE-SCAN, so the link is degraded.

The pieces this PR relies on all check out on my system:

- `hardware.wirelessRegulatoryDatabase = true`, with a plain (uncompressed) regulatory.db in `firmware_class.path`: present, valid, correctly signed, contains my country (NL).
- `iw reg reload` returns 0, so the sync load finds the file and the signature validates.
- The udev rule fires. I verified by tearing the stack down and re-registering cfg80211 at runtime: `modprobe -r rtw89_8852cu rtw88_8822ce mac80211 cfg80211 && modprobe cfg80211`.

The hint still never applies. The boot-time async `request_firmware_nowait("regulatory.db")` never completes: no callback, no success or failure log, even with `cfg80211.dyndbg=+p` on the cmdline. Every `iw reg set` returns 0 and then just queues:

    Pending regulatory request, waiting for it to be processed...
    Timeout while waiting for CRDA to reply, restoring regulatory settings

That loops forever (CRDA hasn't existed for years). The pending state even survives a successful `iw reg reload`, and a clean cfg80211 re-registration combined with this PR's rule still ends at `country 00`.

So: the udev approach is right, but where the async regdb lookup wedges like this, a hint alone doesn't recover. Would you consider having the rule's script run `iw reg reload` before `iw reg set`, or documenting the wedge as a known failure mode? Happy to share the full kernel trace if useful.
