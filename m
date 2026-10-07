From: "wt" <wt@qkzy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] qingjian: split into qingjian-server, qingjian-data, fcitx5-qingjian
Date: Wed, 07 Oct 2026 05:45:23 +0000
Message-ID: <571185.patch.3c445bfe9e4e@nixpkgs.nixlore.dev>
In-Reply-To: <571185@nixpkgs.nixlore.dev>
References: <571185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571185/commits/3c445bfe9e4e50218c61cd85951dc8913543bc9c
X-GitHub-Login: Aozora-Wings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split the single aggregate attribute into three packages following the
nixpkgs convention (one attribute per distribution unit):
- qingjian-server: Rust backend (default buildRustPackage install, no
  hardcoded target triple; binary qingjian-linux-server)
- qingjian-data: official data-v3 release asset (dictionary + hanzhang
  sentence model), versioned against upstream data.lock
- fcitx5-qingjian: fcitx5 addon

The NixOS module now assembles the three packages: fcitx5.addons gets the
addon, the user service runs qingjian-server and injects
QINGJIAN_RESOURCES pointing at the data package by default (dataDir
overrides it).
---
 nixos/modules/i18n/input-method/qingjian.nix |  104 +-
 pkgs/by-name/fc/fcitx5-qingjian/package.nix  |   53 +
 pkgs/by-name/qi/qingjian-data/package.nix    |   41 +
 pkgs/by-name/qi/qingjian-server/Cargo.lock   | 4881 ++++++++++++++++++
 pkgs/by-name/qi/qingjian-server/package.nix  |   65 +
 pkgs/by-name/qi/qingjian/Cargo.lock          | 4881 ------------------
 pkgs/by-name/qi/qingjian/package.nix         |  118 -
 7 files changed, 5108 insertions(+), 5035 deletions(-)
 create mode 100755 pkgs/by-name/fc/fcitx5-qingjian/package.nix
 create mode 100755 pkgs/by-name/qi/qingjian-data/package.nix
 create mode 100644 pkgs/by-name/qi/qingjian-server/Cargo.lock
 create mode 100755 pkgs/by-name/qi/qingjian-server/package.nix
 delete mode 100644 pkgs/by-name/qi/qingjian/Cargo.lock
 delete mode 100644 pkgs/by-name/qi/qingjian/package.nix

[nixlore: this patch is 266654 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/i18n/input-method/qingjian.nix b/nixos/modules/i18n/input-method/qingjian.nix
diff --git a/pkgs/by-name/fc/fcitx5-qingjian/package.nix b/pkgs/by-name/fc/fcitx5-qingjian/package.nix
diff --git a/pkgs/by-name/qi/qingjian-data/package.nix b/pkgs/by-name/qi/qingjian-data/package.nix
diff --git a/pkgs/by-name/qi/qingjian-server/Cargo.lock b/pkgs/by-name/qi/qingjian-server/Cargo.lock
diff --git a/pkgs/by-name/qi/qingjian-server/package.nix b/pkgs/by-name/qi/qingjian-server/package.nix
diff --git a/pkgs/by-name/qi/qingjian/Cargo.lock b/pkgs/by-name/qi/qingjian/Cargo.lock
diff --git a/pkgs/by-name/qi/qingjian/package.nix b/pkgs/by-name/qi/qingjian/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3c445bfe9e4e50218c61cd85951dc8913543bc9c.patch
