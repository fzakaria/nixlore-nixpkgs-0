From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos-test-driver: only depend on vsock things on linux
Date: Thu, 23 Apr 2026 09:56:45 +0000
Message-ID: <512733.patch.6c0ab2edd5b1@nixpkgs.nixlore.dev>
In-Reply-To: <512733@nixpkgs.nixlore.dev>
References: <512733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512733/commits/6c0ab2edd5b1dc43bb598bc6180eba79d9d5e5da
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 69ba17863012..32b2c1af2587 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
 
   buildPythonApplication,
   colorama,
@@ -59,7 +60,6 @@ buildPythonApplication {
     socat
     util-linux
     vde2
-    vhost-device-vsock
   ]
   ++ lib.optionals enableNspawn [
     systemd
@@ -67,6 +67,9 @@ buildPythonApplication {
   ++ lib.optionals enableOCR [
     imagemagick_light
     tesseract4
+  ]
+  ++ lib.optionals stdenv.isLinux [
+    vhost-device-vsock
   ];
 
   # containers test requires extra nix features that are not available in ofborg.
