From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] profile-sync-daemon: 6.50 -> 7.00
Date: Mon, 16 Mar 2026 23:16:25 +0000
Message-ID: <500548.patch.6a9fb1fe9bab@nixpkgs.nixlore.dev>
In-Reply-To: <500548@nixpkgs.nixlore.dev>
References: <500548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500548/commits/6a9fb1fe9bab62596eac82ef44fdeaa43debb849
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the package, and adds fuse-overlayfs path because upstream uses that now rather than old helper.

Add simple passthru test to ensure that script executes.
---
 .../pr/profile-sync-daemon/package.nix        | 46 ++++++++++++++++---
 1 file changed, 39 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pr/profile-sync-daemon/package.nix b/pkgs/by-name/pr/profile-sync-daemon/package.nix
index c5117b370235..26d6d1fdac05 100644
--- a/pkgs/by-name/pr/profile-sync-daemon/package.nix
+++ b/pkgs/by-name/pr/profile-sync-daemon/package.nix
@@ -3,32 +3,64 @@
   stdenv,
   fetchFromGitHub,
   util-linux,
+  fuse-overlayfs,
+  runCommand,
+  writableTmpDirAsHomeHook,
+  makeWrapper,
   coreutils,
+  rsync,
+  kmod,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "profile-sync-daemon";
-  version = "6.50";
+  version = "7.00";
 
   src = fetchFromGitHub {
     owner = "graysky2";
     repo = "profile-sync-daemon";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Wb9YLxuu9i9s/Y6trz5NZDU9WRywe3138cp5Q2gWbxM=";
+    hash = "sha256-XlpKHU+TvTxDGvpfr4wRV4GsVyVmxEKQ7J4Ac2sqybo=";
   };
 
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
   installPhase = ''
     PREFIX=\"\" DESTDIR=$out make install
     substituteInPlace $out/bin/profile-sync-daemon \
-      --replace "/usr/" "$out/" \
-      --replace "sudo " "/run/wrappers/bin/sudo "
+      --replace-fail "/usr/bin/fuse-overlayfs" "${fuse-overlayfs}/bin/fuse-overlayfs" \
+      --replace-fail "/usr/share/" "$out/share/" \
+      --replace-fail "sudo " "/run/wrappers/bin/sudo "
     # $HOME detection fails (and is unnecessary)
     sed -i '/^HOME/d' $out/bin/profile-sync-daemon
-    substituteInPlace $out/bin/psd-overlay-helper \
-      --replace "PATH=/usr/bin:/bin" "PATH=${util-linux.bin}/bin:${coreutils}/bin" \
-      --replace "sudo " "/run/wrappers/bin/sudo "
+    wrapProgram $out/bin/profile-sync-daemon \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          rsync
+          kmod
+        ]
+      }
   '';
 
+  passthru.tests.simple =
+    runCommand "profile-sync-daemon preview"
+      {
+        nativeBuildInputs = [
+          finalAttrs.finalPackage
+          writableTmpDirAsHomeHook
+        ];
+      }
+      ''
+        # The script tells you to modify your config and to run again.
+        profile-sync-daemon preview
+        profile-sync-daemon preview
+
+        touch $out
+      '';
+
   meta = {
     description = "Syncs browser profile dirs to RAM";
     longDescription = ''
