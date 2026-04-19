From: "zperlman" <zperlman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.{lxmf,nomadnet}: init; rns: 1.1.6, add pyserial dep
Date: Sun, 19 Apr 2026 04:52:29 +0000
Message-ID: <511308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511308
X-GitHub-Login: zperlman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds lxmf and nomadnet to nixpkgs, and updates rns to 1.1.6 with pyserial 
added as a dependency (fixes #336766 — RNodeInterface fails without it).

- python3Packages.lxmf 0.9.4: new package
- python3Packages.nomadnet 0.9.9: new package  
- python3Packages.rns 1.1.6: update, add pyserial to propagatedBuildInputs

Notes:
- nomadnet has an undeclared dependency on msgpack not listed in setup.py 
  but required at runtime. Added to propagatedBuildInputs.
- lxmf 0.9.4 is wheel-only on PyPI. fetchurl used with direct wheel URL 
  as fetchPypi wheel URL construction produces a 404.

Tested: all three packages build successfully on NixOS 24.11.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511308
base-commit: ecdbf7aeb0685ac5df273d7d8eb07801482725db
