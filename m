From: "MoeLeak" <i@leak.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 64gram: fix darwin build with Qt 6.11
Date: Sat, 16 May 2026 06:54:54 +0000
Message-ID: <520733.patch.76306f127bc1@nixpkgs.nixlore.dev>
In-Reply-To: <520733@nixpkgs.nixlore.dev>
References: <520733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520733/commits/76306f127bc15cd09ef1e450cc0c75b2ab3b2333
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_6/_64gram/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index fbc065a082ea..dac560ff441b 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -20,6 +20,16 @@ telegram-desktop.override {
       fetchSubmodules = true;
     };
 
+    # Newer 64gram releases include this file. Qt 6.11 dropped the edit
+    # menu roles, and keeps those actions working through TextHeuristicRole.
+    postPatch = (old.postPatch or "") + ''
+      if [ -f Telegram/SourceFiles/platform/mac/global_menu_mac.mm ]; then
+        substituteInPlace Telegram/SourceFiles/platform/mac/global_menu_mac.mm \
+          --replace-fail '#if QT_VERSION >= QT_VERSION_CHECK(6, 8, 0)' \
+                         '#if QT_VERSION >= QT_VERSION_CHECK(6, 8, 0) && QT_VERSION < QT_VERSION_CHECK(6, 11, 0)'
+      fi
+    '';
+
     meta = {
       description = "Unofficial Telegram Desktop providing Windows 64bit build and extra features";
       license = lib.licenses.gpl3Only;
