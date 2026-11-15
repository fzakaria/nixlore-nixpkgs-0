From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbsd.mkDerivation: fix meta overriding
Date: Sun, 15 Nov 2026 13:29:44 +0000
Message-ID: <588599.patch.cedf09f18124@nixpkgs.nixlore.dev>
In-Reply-To: <588599@nixpkgs.nixlore.dev>
References: <588599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588599/commits/cedf09f1812469c3f99b2b4bdb291a1434632394
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this sets https://github.com/alyssais as maintainer for lots of the netbsd packages again.
It also sets their license to bsd2.
not sure if that is entirely correct, but i think this behaviour was likely the intended behaviour.
---
 .../bsd/netbsd/pkgs/mkDerivation.nix           | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix
index 8d7d37096b60..b837cc2f80c2 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/mkDerivation.nix
@@ -90,14 +90,6 @@ lib.makeOverridable (
       makeFlags = defaultMakeFlags;
 
       strictDeps = true;
-
-      meta = {
-        maintainers = with lib.maintainers; [
-          qyliss
-        ];
-        platforms = lib.platforms.unix;
-        license = lib.licenses.bsd2;
-      };
     }
     // lib.optionalAttrs stdenv'.hasCC {
       # TODO should CC wrapper set this?
@@ -116,6 +108,16 @@ lib.makeOverridable (
       dontBuild = true;
     }
     // attrs
+    // {
+      meta = {
+        maintainers = with lib.maintainers; [
+          qyliss
+        ];
+        platforms = lib.platforms.unix;
+        license = lib.licenses.bsd2;
+      }
+      // attrs.meta or { };
+    }
     // {
       # Files that use NetBSD-specific macros need to have nbtool_config.h
       # included ahead of them on non-NetBSD platforms.
