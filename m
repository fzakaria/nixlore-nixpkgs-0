From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.python-kadmin-rs: fix build against krb5 v1.22
Date: Thu, 18 Sep 2025 11:36:11 +0000
Message-ID: <444005.patch.7da6703f2b25@nixpkgs.nixlore.dev>
In-Reply-To: <444005@nixpkgs.nixlore.dev>
References: <444005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444005/commits/7da6703f2b25f6c8d4cfee9ee8157cb2f8922cb5
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-kadmin-rs/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/python-kadmin-rs/default.nix b/pkgs/development/python-modules/python-kadmin-rs/default.nix
index 2ce0487f285f..c4f18d0f4e09 100644
--- a/pkgs/development/python-modules/python-kadmin-rs/default.nix
+++ b/pkgs/development/python-modules/python-kadmin-rs/default.nix
@@ -27,6 +27,12 @@ buildPythonPackage rec {
     hash = "sha256-FEOWsUQhLXU1xqaTLe6GKO1OYi5fVDyT1dowiAyzbGI=";
   };
 
+  postPatch = ''
+    # https://github.com/authentik-community/kadmin-rs/issues/213
+    substituteInPlace kadmin-sys/build.rs \
+      --replace-fail 'bindgen::builder()' 'bindgen::builder().allowlist_type("krb5_boolean")'
+  '';
+
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     hash = "sha256-tvjwNfjMc8k4GK9rZXFG9CfcSlUW/B95YimLtH4iEbM=";
