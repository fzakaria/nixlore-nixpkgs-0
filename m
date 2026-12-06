From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl_legacy: add meta.problems.removal
Date: Sun, 06 Dec 2026 19:23:46 +0000
Message-ID: <598422.patch.90a06356ba82@nixpkgs.nixlore.dev>
In-Reply-To: <598422@nixpkgs.nixlore.dev>
References: <598422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598422/commits/90a06356ba826f7271ed293d3788827b24b772cd
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 605a9369b4a3..b082166f49cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5881,9 +5881,15 @@ with pkgs;
     };
   };
 
-  openssl_legacy = openssl.override {
-    conf = ../development/libraries/openssl/openssl_legacy.cnf;
-  };
+  openssl_legacy =
+    (openssl.override {
+      conf = ../development/libraries/openssl/openssl_legacy.cnf;
+    }).overrideAttrs
+      (prevAttrs: {
+        meta = prevAttrs.meta // {
+          problems.removal.message = "This package has been removed on unstable. It is a helper for migrating from OpenSSL 1.1 and is now obsolete.";
+        };
+      });
 
   inherit (callPackages ../development/libraries/openssl { })
     openssl_3_5
