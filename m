From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixosTests.i18n: Add tests of the C locale
Date: Sun, 09 Nov 2025 09:44:27 +0000
Message-ID: <460010.patch.d0e5fb3fd228@nixpkgs.nixlore.dev>
In-Reply-To: <460010@nixpkgs.nixlore.dev>
References: <460010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460010/commits/d0e5fb3fd2284412686059ed50545374eeb97540
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/i18n.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/tests/i18n.nix b/nixos/tests/i18n.nix
index a0493b7c62f5..910320a2d41e 100644
--- a/nixos/tests/i18n.nix
+++ b/nixos/tests/i18n.nix
@@ -38,6 +38,21 @@
         };
       };
     };
+    Csimple = {
+      i18n = {
+        defaultLocale = "C";
+      };
+    };
+    CnonDefault = {
+      i18n = {
+        defaultLocale = "en_US.UTF-8";
+        extraLocaleSettings = {
+          LC_COLLATE = "C";
+          LC_MESSAGES = "C";
+          LC_TIME = "C";
+        };
+      };
+    };
   };
   testScript = { nodes, ... }: "";
 }
