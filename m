From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbittorrent-enhanced: fix Darwin build with Qt 6.12
Date: Tue, 24 Nov 2026 07:15:00 +0000
Message-ID: <592454.patch.419ecd481c1d@nixpkgs.nixlore.dev>
In-Reply-To: <592454@nixpkgs.nixlore.dev>
References: <592454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592454/commits/419ecd481c1d1b3086e232bec82d1ad72b25aa1a
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
