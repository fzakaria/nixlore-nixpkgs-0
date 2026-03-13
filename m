From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] backintime: add keyringBackends
Date: Fri, 13 Mar 2026 02:19:46 +0000
Message-ID: <499443.patch.c7672db19cd1@nixpkgs.nixlore.dev>
In-Reply-To: <499443@nixpkgs.nixlore.dev>
References: <499443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499443/commits/c7672db19cd153f2268d292939248fdae46460e2
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backintime-qt/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/backintime-qt/package.nix b/pkgs/by-name/ba/backintime-qt/package.nix
index 2a5f29aae507..52a2ff52452a 100644
--- a/pkgs/by-name/ba/backintime-qt/package.nix
+++ b/pkgs/by-name/ba/backintime-qt/package.nix
@@ -15,16 +15,26 @@
   qt6,
   man,
   asciidoctor,
+  keyringBackends ?
+    ps: with ps; [
+      secretstorage
+      keyrings-alt
+      keyring-pass
+    ],
 }:
 
 let
   python' = python3.withPackages (
-    ps: with ps; [
+    ps:
+    with ps;
+    [
       pyqt6
       backintime-common
+      dbus-python
       keyring
       packaging
     ]
+    ++ (keyringBackends ps)
   );
   diffProgram =
     if meldSupport then
