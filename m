From: "Quinn Unger" <quinn.unger@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] quartus-prime-lite: update version-to-url mapping to support pro variant
Date: Mon, 19 Oct 2026 13:01:25 +0000
Message-ID: <575988.patch.3af74816e984@nixpkgs.nixlore.dev>
In-Reply-To: <575988@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988/commits/3af74816e98452e6289c683c264be9705aef90cb
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quartus-prime-lite/quartus.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index 0bd452feaf17..ccc52a0283d3 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -138,8 +138,20 @@ stdenv.mkDerivation (finalAttrs: {
     mainInstaller = "QuartusLiteSetup-${finalAttrs.version}-linux.run";
     # Make it a bit easier to override the download URL schema.
     baseURL = "https://download.altera.com/akdlm/software/acdsinst";
-    # e.g. "23.1std.1.993" -> "23.1std/993"
-    URLdir = "${lib.versions.majorMinor finalAttrs.version}std/${lib.elemAt (lib.splitVersion finalAttrs.version) 4}/ib_installers";
+    # e.g.
+    # "23.1std.1.993" -> "23.1std.1/993"
+    # "24.1std.0.1077" -> "24.1std/1077"
+    # "26.1.1.130" -> "26.1.1/130"
+    # "26.1.0.110" -> "26.1/110"
+    URLdir =
+      let
+        split = lib.splitString "." finalAttrs.version;
+        patch = builtins.elemAt split 2;
+        shortVer = builtins.concatStringsSep "." (
+          (lib.take 2 split) ++ (lib.optional (patch != "0") patch)
+        );
+      in
+      "${shortVer}/${builtins.elemAt split 3}/ib_installers";
     download =
       name: hash:
       fetchurl {
