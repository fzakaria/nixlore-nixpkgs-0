From: "Mark Polyakov" <mark@markasoftware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrum-ltc: disable python-ecdsa by default
Date: Tue, 20 Jan 2026 07:23:44 +0000
Message-ID: <481861.patch.b5be54152c3e@nixpkgs.nixlore.dev>
In-Reply-To: <481861@nixpkgs.nixlore.dev>
References: <481861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481861/commits/b5be54152c3e903195e5b62c69614661d4c76d1c
X-GitHub-Login: markasoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/ltc.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/electrum/ltc.nix b/pkgs/applications/misc/electrum/ltc.nix
index 439b12f7555d..18a23224f77d 100644
--- a/pkgs/applications/misc/electrum/ltc.nix
+++ b/pkgs/applications/misc/electrum/ltc.nix
@@ -8,6 +8,7 @@
   zbar,
   secp256k1,
   enableQt ? true,
+  enablePythonEcdsa ? false,
   qtwayland,
 }:
 
@@ -82,15 +83,17 @@ python3.pkgs.buildPythonApplication {
       requests
       scrypt
       # plugins
-      btchip-python
-      ckcc-protocol
-      keepkey
-      trezor
       distutils
     ]
     ++ lib.optionals enableQt [
       pyqt5
       qdarkstyle
+    ]
+    ++ lib.optionals enablePythonEcdsa [
+      btchip-python
+      ckcc-protocol
+      keepkey
+      trezor
     ];
 
   patches = [
