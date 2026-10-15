From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/42] linux.installTargetFor: export helper
Date: Thu, 15 Oct 2026 11:29:30 +0000
Message-ID: <574418.patch.56b86665ae44@nixpkgs.nixlore.dev>
In-Reply-To: <574418@nixpkgs.nixlore.dev>
References: <574418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574418/commits/56b86665ae440c68b64379bec705ab33ccf12d7d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/build.nix | 33 ++++++++++++++-----------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index bb6aa4ca7b29..5cc6c7a9a2d7 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -171,6 +171,22 @@ lib.makeOverridable (
       rustc-unwrapped
       rust-bindgen-unwrapped
     ];
+
+    # Some image types need special install targets
+    installTargetFor =
+      target:
+      if
+        (target == "zImage" || target == "Image.gz" || target == "vmlinuz.efi")
+        && builtins.elem stdenv.hostPlatform.linuxArch [
+          "arm"
+          "arm64"
+          "parisc"
+          "riscv"
+        ]
+      then
+        "zinstall"
+      else
+        "install";
   in
 
   stdenv.mkDerivation {
@@ -572,24 +588,11 @@ lib.makeOverridable (
       baseVersion = lib.head (lib.splitString "-rc" version);
       kernelOlder = lib.versionOlder baseVersion;
       kernelAtLeast = lib.versionAtLeast baseVersion;
+      inherit installTargetFor;
     };
 
-    # Some image types need special install targets
     installTargets = [
-      (
-        if
-          (target == "zImage" || target == "Image.gz" || target == "vmlinuz.efi")
-          && builtins.elem stdenv.hostPlatform.linuxArch [
-            "arm"
-            "arm64"
-            "parisc"
-            "riscv"
-          ]
-        then
-          "zinstall"
-        else
-          "install"
-      )
+      (installTargetFor target)
     ]
     ++ lib.optionals isModular [ "modules_install" ]
     ++ lib.optionals buildDTBs [ "dtbs_install" ];
