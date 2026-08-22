From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/modemmanager: fix missing awk and xxd in FCC unlock script PATH
Date: Sat, 22 Aug 2026 09:34:23 +0000
Message-ID: <555338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555338
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The FCC unlock scripts use a few helpers not automatically included with systemd, which we need to set up the service path for. Two of the scripts that come from upstream use awk and xxd, which were missing in the list. That made the script mistakenly yield an empty response, which ultimately makes the unlock fail.

As of today, this fix covers the MediaTek T700, sold e.g. with the ThinkPad X1 Yoga Gen 8 as Fibocom FM350-GL.

## Related

Affected unlock scripts upstream: ([linux-mobile-broadband/ModemManager](https://github.com/linux-mobile-broadband/ModemManager))

- [data/dispatcher-fcc-unlock/14c3](https://github.com/linux-mobile-broadband/ModemManager/blob/main/data/dispatcher-fcc-unlock/14c3) (currently included in nixpkgs)
- [data/dispatcher-fcc-unlock/8086:7360](https://github.com/linux-mobile-broadband/ModemManager/blob/main/data/dispatcher-fcc-unlock/8086:7360) (upcoming, not yet included here)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/555338
base-commit: ab4c7668ed4f2c8f3567d79f4c359d837c33bfef
