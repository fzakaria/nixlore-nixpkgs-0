From: "Anjishnu Banerjee" <kaezr.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qmk-udev-rules: migrate to new qmk_udev repo 0.1.23
Date: Fri, 25 Sep 2026 10:37:48 +0000
Message-ID: <566801.patch.fa1cf69240ff@nixpkgs.nixlore.dev>
In-Reply-To: <566801@nixpkgs.nixlore.dev>
References: <566801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566801/commits/fa1cf69240ff36349488f7dfe3f220c7c2bcf694
X-GitHub-Login: kaezrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (claude-sonnet-4-6)
---
 pkgs/by-name/qm/qmk-udev-rules/package.nix | 25 +++++++++++-----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/qm/qmk-udev-rules/package.nix b/pkgs/by-name/qm/qmk-udev-rules/package.nix
index 74527eaf3597..78dabc4da183 100644
--- a/pkgs/by-name/qm/qmk-udev-rules/package.nix
+++ b/pkgs/by-name/qm/qmk-udev-rules/package.nix
@@ -10,34 +10,33 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qmk-udev-rules";
-  version = "0.27.13";
+  version = "0.1.23";
 
   src = fetchFromGitHub {
     owner = "qmk";
-    repo = "qmk_firmware";
-    tag = finalAttrs.version;
-    hash = "sha256-Zs508OQ0RYCg0f9wqR+VXUmVvhP/jCA3piwRq2ZpR84=";
+    repo = "qmk_udev";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LpyYjngahl4ws0e8l3cSYiPc23Okiq1uhff/oAj9uMo=";
   };
 
-  dontBuild = true;
-
   nativeBuildInputs = [
     udevCheckHook
   ];
 
   doInstallCheck = true;
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D util/udev/50-qmk.rules $out/lib/udev/rules.d/50-qmk.rules
+  installFlags = [
+    "PREFIX=$(out)"
+  ];
 
-    runHook postInstall
+  postInstall = ''
+    substituteInPlace $out/lib/udev/rules.d/50-qmk.rules \
+      --replace-fail 'qmk_id %S%p' "$out/lib/udev/qmk_id %S%p"
   '';
 
   meta = {
-    homepage = "https://github.com/qmk/qmk_firmware";
-    description = "Official QMK udev rules list";
+    homepage = "https://github.com/qmk/qmk_udev";
+    description = "A small program that udev uses to identify QMK keyboards";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
