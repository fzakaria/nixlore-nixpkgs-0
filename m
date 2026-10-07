From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] gnuradio: use writableTmpDirAsHomeHook
Date: Wed, 07 Oct 2026 13:45:27 +0000
Message-ID: <571327.patch.c72983ba1c29@nixpkgs.nixlore.dev>
In-Reply-To: <571327@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327/commits/c72983ba1c29193dc333dbcacdb2785e9a759910
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 3b04c466c0b4..8cdd4a85ddfe 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -10,6 +10,7 @@
   volk,
   cppunit,
   ctestCheckHook,
+  writableTmpDirAsHomeHook,
   orc,
   boost,
   spdlog,
@@ -376,9 +377,9 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [
     # To allow easier future test manipulations
     ctestCheckHook
+    writableTmpDirAsHomeHook
   ];
   preCheck = ''
-    export HOME=$(mktemp -d)
     export QT_QPA_PLATFORM=offscreen
   ''
   + lib.optionalString (hasFeature "gr-qtgui") ''
