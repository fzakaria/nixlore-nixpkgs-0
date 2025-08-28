From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfel: 1.3.2 -> 1.3.3
Date: Thu, 28 Aug 2025 09:23:57 +0000
Message-ID: <437849.patch.101dda374a40@nixpkgs.nixlore.dev>
In-Reply-To: <437849@nixpkgs.nixlore.dev>
References: <437849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437849/commits/101dda374a408640897bb58180e06bb3fea3f9f8
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xboot/xfel/compare/v1.3.2...v1.3.3
---
 pkgs/by-name/xf/xfel/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xf/xfel/package.nix b/pkgs/by-name/xf/xfel/package.nix
index cdd368dc2418..7eecffcbc3bc 100644
--- a/pkgs/by-name/xf/xfel/package.nix
+++ b/pkgs/by-name/xf/xfel/package.nix
@@ -8,24 +8,26 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfel";
-  version = "1.3.2";
+  version = "1.3.3";
 
   src = fetchFromGitHub {
     owner = "xboot";
     repo = "xfel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fmf+jqCWC7RaLknr/TyRV6VQz4+fp83ynHNk2ACkyfQ=";
+    hash = "sha256-5Io2qOIeGovDpbxSlmqtGMrGMxUjMu/e1304euTEtJc=";
   };
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "/usr/local" "$out" \
+      --replace-fail "/etc" "$out/etc" \
+      --replace-fail "/usr/share" "$out/share"
+  '';
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ libusb1 ];
 
-  makeFlags = [
-    "DESTDIR=$(out)"
-    "PREFIX=/"
-  ];
-
   doInstallCheck = true;
 
   meta = {
