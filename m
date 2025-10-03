From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] [Backport release-25.05] bcachefs-tools: 1.31.0 -> 1.31.6; Bcachefs out of tree module, Bcachefs package and scrub nixos option
Date: Fri, 03 Oct 2025 10:34:15 +0000
Message-ID: <448195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448195
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As much as I hate backporting feature updates to stable, this has become necessary with 6.18 no longer having Bcachefs in tree module.

This backports: 

1. https://github.com/NixOS/nixpkgs/pull/415614
2. https://github.com/NixOS/nixpkgs/pull/419473
3. https://github.com/NixOS/nixpkgs/pull/419830
4. https://github.com/NixOS/nixpkgs/pull/422961
5. https://github.com/NixOS/nixpkgs/pull/434476
6. https://github.com/NixOS/nixpkgs/pull/442667
7. https://github.com/NixOS/nixpkgs/pull/444428
8. https://github.com/NixOS/nixpkgs/pull/447552
9. https://github.com/NixOS/nixpkgs/pull/445441
10. https://github.com/NixOS/nixpkgs/pull/446975
11. https://github.com/NixOS/nixpkgs/pull/447453

While I realise we could have shaved off some unrelated feature updates (like the scrub module and systemd stuff), everything from unstable has been backported just so we don't have to deal with conflict resolution.

Scrub module and also the bcachefs option meet the backport criteria (they are new modules essentially).

This was tested by running `bcachefs.passthru.tests`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/448195
base-commit: 271c0f94cb49bcdd48c8c75897f43b525183ef50
