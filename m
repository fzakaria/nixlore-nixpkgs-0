From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.powerdevil: backport patch recommended by upstream
Date: Tue, 22 Sep 2026 14:50:03 +0000
Message-ID: <565879.patch.28d548045197@nixpkgs.nixlore.dev>
In-Reply-To: <565879@nixpkgs.nixlore.dev>
References: <565879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565879/commits/28d5480451977e7995b90e950b99d87b00bdd2e2
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/powerdevil/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/kde/plasma/powerdevil/default.nix b/pkgs/kde/plasma/powerdevil/default.nix
index ae2b56a004f2..30793431642a 100644
--- a/pkgs/kde/plasma/powerdevil/default.nix
+++ b/pkgs/kde/plasma/powerdevil/default.nix
@@ -3,10 +3,20 @@
   pkg-config,
   ddcutil,
   qtwayland,
+  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "powerdevil";
 
+  patches = [
+    # backport fix for spurious low battery notifications
+    # FIXME: remove in 6.7.6
+    (fetchpatch {
+      url = "https://invent.kde.org/plasma/powerdevil/-/commit/54f8a4a848fa02d06fefc5543f35224eef73670c.diff";
+      hash = "sha256-YWUyOhFRUwzi+ISM2+TGctNDSUYc851U/b5hKkTmWXY=";
+    })
+  ];
+
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     ddcutil
