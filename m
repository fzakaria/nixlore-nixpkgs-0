From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pure-magic-rs: fix license
Date: Sat, 26 Sep 2026 19:28:11 +0000
Message-ID: <567223.patch.a7d8a12d72df@nixpkgs.nixlore.dev>
In-Reply-To: <567223@nixpkgs.nixlore.dev>
References: <567223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567223/commits/a7d8a12d72dfd3527d3e2c7b5c35f483a6454de1
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/pure-magic-rs/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pure-magic-rs/default.nix b/pkgs/development/python-modules/pure-magic-rs/default.nix
index 4d8f8903209c..695a5b592b83 100644
--- a/pkgs/development/python-modules/pure-magic-rs/default.nix
+++ b/pkgs/development/python-modules/pure-magic-rs/default.nix
@@ -40,7 +40,12 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Safe Rust implementation of libmagic";
     homepage = "https://github.com/qjerome/magic-rs";
-    license = lib.licenses.gpl3Only;
+    license =
+      with lib.licenses;
+      OR [
+        gpl3Only
+        bsd2
+      ];
     maintainers = with lib.maintainers; [ fab ];
   };
 })
