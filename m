From: "Qubic" <ThatQubicFox@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gns3-gui: 2.2.56.1 -> 2.2.59
Date: Tue, 30 Jun 2026 16:01:40 +0000
Message-ID: <537111.patch.3fc50d6cbe63@nixpkgs.nixlore.dev>
In-Reply-To: <537111@nixpkgs.nixlore.dev>
References: <537111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537111/commits/3fc50d6cbe6363c969206624dc40024c45c731bd
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gns3-gui/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gn/gns3-gui/package.nix b/pkgs/by-name/gn/gns3-gui/package.nix
index fa776a6a26a8..1122f03bc456 100644
--- a/pkgs/by-name/gn/gns3-gui/package.nix
+++ b/pkgs/by-name/gn/gns3-gui/package.nix
@@ -12,24 +12,16 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gns3-gui";
-  version = "2.2.56.1";
+  version = "2.2.59";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GNS3";
     repo = "gns3-gui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HBTBwn7jAW/SXFTfPbO08bDG5NfS3tuic/Z0ib1/Uo8=";
+    hash = "sha256-eYtuGVRfgUFBLxGT0xfiMhbjoMzc6F/VHjI9VN3ADAs=";
   };
 
-  patches = [
-    # Fix tests after PyQt6 migration
-    (fetchpatch {
-      url = "https://github.com/GNS3/gns3-gui/commit/e6e2a1cafbc3ce4be9cca3428e60400f25806cde.patch";
-      hash = "sha256-T15OCqm+Te9ZOCg/kFf/fd2DY75LfaLHskAAgGYMloI=";
-    })
-  ];
-
   pythonRelaxDeps = [
     "jsonschema"
     "psutil"
@@ -51,6 +43,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     setuptools
     sip
     truststore
+    qdarkstyle
   ];
 
   dontWrapQtApps = true;
