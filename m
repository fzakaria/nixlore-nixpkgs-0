From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbittorrent-enhanced: fix Darwin build with Qt 6.12
Date: Sat, 05 Dec 2026 13:32:58 +0000
Message-ID: <597927.patch.31bfdfa7c232@nixpkgs.nixlore.dev>
In-Reply-To: <597927@nixpkgs.nixlore.dev>
References: <597927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597927/commits/31bfdfa7c232d24ed95cb879852ac7ba2a35b703
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 419ecd481c1d1b3086e232bec82d1ad72b25aa1a)
---
 pkgs/by-name/qb/qbittorrent-enhanced/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
index 31ee4a365f90..d48125e026dc 100644
--- a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
+++ b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
@@ -16,6 +16,11 @@
     hash = "sha256-frAmiYQekEzIgWeSqHVAlTY5u6j7eH8Nx8MaqHjZU9E=";
   };
 
+  postPatch = (old.postPatch or "") + ''
+    substituteInPlace src/gui/log/loglistview.cpp src/gui/optionsdialog.cpp \
+      --replace-fail "#ifdef Q_OS_MAC" "#ifdef Q_OS_MACOS"
+  '';
+
   meta = old.meta // {
     description = "Unofficial enhanced version of qBittorrent, a BitTorrent client";
     homepage = "https://github.com/c0re100/qBittorrent-Enhanced-Edition";
