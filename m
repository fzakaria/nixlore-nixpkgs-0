From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: fix systemd-boot assertion issue introducted in #535309
Date: Wed, 01 Jul 2026 17:15:51 +0000
Message-ID: <537505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537505
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 @ninelore 

As requested in https://github.com/NixOS/nixpkgs/pull/535825#issuecomment-4817029881 I checked treewide all the assertions checking `kernel.features`.

There's 3 of them:

The one @ninelore reported that defaults to true:
https://github.com/NixOS/nixpkgs/blob/aab6fe761bf869a49fa1d422e9cb49257b9131e6/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix#L555

One in the firewall that defaults to false:
https://github.com/NixOS/nixpkgs/blob/c82077ea1b3506164fbf72488189a7a9be84bc08/nixos/modules/services/networking/firewall-iptables.nix#L46

One in graphics that defaults to false:
https://github.com/NixOS/nixpkgs/blob/6f0d45a61e26ea874e70a42717d1eb2480b14b86/nixos/modules/hardware/graphics.nix#L128

Only the one in `systemd-boot` needed change to be robust against `features` being `{}` so this PR only contains a one-line change.

As I said before, I am not a fan of `efiBootStub` defaulting to `true` but I think we agreed that this was the best fix for now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/537505
base-commit: 6f0d45a61e26ea874e70a42717d1eb2480b14b86
