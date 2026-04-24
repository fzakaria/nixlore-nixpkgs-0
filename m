From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl_4_0: add option to use custom EC curves again
Date: Fri, 24 Apr 2026 14:13:22 +0000
Message-ID: <513096.patch.5501701fda18@nixpkgs.nixlore.dev>
In-Reply-To: <513096@nixpkgs.nixlore.dev>
References: <513096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513096/commits/5501701fda18f9c29f4ff1b478c63267267760b9
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSSL 4.0 disabled custom EC curves (besides the typically used named curves).
Add an option for this, as this is sometimes needed for cryptography research
or custom protocols and emulators. Don't enable by default, as the typical user
probably does not need this.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/development/libraries/openssl/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index bfbfe1de963e..58810db307a8 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -11,6 +11,10 @@
   cryptodev,
   withZlib ? false,
   zlib,
+  # allow usage of fully specified curves instead
+  # of only named curves
+  # (first disabled in 4.0.0 by default)
+  enableExplicitCurves ? false,
   enableSSL2 ? false,
   enableSSL3 ? false,
   enableMD2 ? false,
@@ -228,6 +232,9 @@ let
       # trying to build binaries statically.
       ++ lib.optional static "no-ct"
       ++ lib.optional withZlib "zlib"
+      ++ lib.optional (
+        lib.versionAtLeast version "4.0.0" && enableExplicitCurves
+      ) "enable-ec_explicit_curves"
       # /dev/crypto support has been dropped in OpenBSD 5.7.
       #
       # OpenBSD's ports does this too,
