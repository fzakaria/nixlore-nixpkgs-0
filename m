From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] pidginPackages.tdlib-purple: fixed build
Date: Mon, 29 Jun 2026 17:17:42 +0000
Message-ID: <536731.patch.460db8e19174@nixpkgs.nixlore.dev>
In-Reply-To: <536731@nixpkgs.nixlore.dev>
References: <536731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536731/commits/460db8e19174a53dbc9d1d1c7057f8fd00840cc3
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pidgin/pidgin-plugins/tdlib-purple/default.nix     | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
index 2c82d1852148..f35e3c4e1065 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
@@ -7,6 +7,8 @@
   pidgin,
   tdlib,
   openssl,
+  pkg-config,
+  gettext,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,7 +31,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    libwebp
+    gettext
+  ];
+
   buildInputs = [
     libwebp
     pidgin
