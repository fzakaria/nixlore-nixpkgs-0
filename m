From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gitea-actions-runner: re-register on token change
Date: Mon, 04 May 2026 23:42:46 +0000
Message-ID: <516679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516679
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/gitea-actions-runner: re-register on token change

The ExecStartPre script already re-registers when labels change
(.labels fingerprint) but ignores token changes. A token change
(e.g. switching from user-level to instance-level scope) has no
effect until the .runner file is manually deleted.

CC @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516679
base-commit: 7da8e7147114e14b75fe0b187b33a2cd55b777f5
