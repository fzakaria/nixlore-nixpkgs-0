From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libiscsi: modernize and fix license
Date: Tue, 08 Dec 2026 18:18:40 +0000
Message-ID: <599521.patch.22e65b83a570@nixpkgs.nixlore.dev>
In-Reply-To: <599521@nixpkgs.nixlore.dev>
References: <599521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599521/commits/22e65b83a570dacde893dc8724bdfdc9463ff90a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The library is LGPL-2.1-or-later but the installed utilities are
GPL-2.0-or-later

(cherry picked from commit 4b7ed9a55d47d1a747a9bed89ac4833bea141569)
---
 pkgs/by-name/li/libiscsi/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libiscsi/package.nix b/pkgs/by-name/li/libiscsi/package.nix
index d76723def948..e7a75d63d740 100644
--- a/pkgs/by-name/li/libiscsi/package.nix
+++ b/pkgs/by-name/li/libiscsi/package.nix
@@ -40,7 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "iSCSI client library and utilities";
     homepage = "https://github.com/sahlberg/libiscsi";
-    license = lib.licenses.lgpl2;
+    license =
+      with lib.licenses;
+      AND [
+        lgpl21Plus # library
+        gpl2Plus # utilities
+      ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ misuzu ];
   };
