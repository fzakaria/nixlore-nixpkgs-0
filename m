From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: KVMD
Date: Fri, 25 Jul 2025 01:51:14 +0000
Message-ID: <428203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428203
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Background

KVMD is the main daemon of the 'PiKVM' device, designed as a line of open-source out-of-band management controllers. This lets you control computers remotely at BIOS and early-userspace level. A more detailed explanation about their precise nature is below.

### Links

Software website: https://github.com/pikvm/kvmd
Main project git repo (with primary issue tracker): https://github.com/pikvm/pikvm
Main project website: https://pikvm.org/

### Explanation

For those less familiar, the idea behind these devices, is that they are small computers that hook up to the various facilities of another machine to control it at a sub-OS level, without any cooperation from the OEM to support such a feature. This allows you to, for instance, see the screen contents as rendered to a virtual monitor for BIOS and early userspace, send keyboard & mouse presses, control ATX signals for forcefully rebooting the machine, etc. This is an incredibly useful feature for homelabs and small datacenters, for situations where other remote management solutions (such as SSH) cannot function. KVMD is the main daemon facilitating this feature for the PiKVM, which makes it a natural first target for making the project more Nix-y.

Of course, reproducible, auditable deployments seem quite critical for such a vital and security sensitive piece of hardware. While it's quite useful to run this on Pi devices in particular, thanks to their embedded form factor, fairly decent amount of processing power, and suite of GPIO pins -- this tooling could in principle be adapted to work on any general-purpose computer, regardless of architecture or brand, which could likely reduce the cost of such solutions for some people. It looks like people have [made progress in this direction in the past](https://github.com/purplepalmdash/pikvmx86), but the lack of Nixification likely made these projects less sustainable.

### Prior art

See @MatthewCroughan's work here: https://github.com/MatthewCroughan/nixkvm/tree/wip (wip branch)
See drozdziak1's work here: https://github.com/drozdziak1/nixos-pikvm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428203
