From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tests.vmTools: add a releaseTools.debBuild test
Date: Wed, 07 Oct 2026 22:19:50 +0000
Message-ID: <571523.patch.b32f5b15fc23@nixpkgs.nixlore.dev>
In-Reply-To: <571523@nixpkgs.nixlore.dev>
References: <571523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571523/commits/b32f5b15fc237a303e0e4f96ad3c8e68fd6fc405
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds GNU hello into a .deb on Debian 13 and checks that the package
holds hello and nothing from the Nix store. This covers #433008 and the
checkinstall problems behind it.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/build-support/vm/test.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/build-support/vm/test.nix b/pkgs/build-support/vm/test.nix
index 066843999de8..add645ccab8e 100644
--- a/pkgs/build-support/vm/test.nix
+++ b/pkgs/build-support/vm/test.nix
@@ -2,6 +2,7 @@
   hello,
   patchelf,
   pcmanfm,
+  releaseTools,
   runCommand,
   stdenv,
   vmTools,
@@ -85,6 +86,23 @@ in
       ''
   );
 
+  # The .deb has to hold what `make install` installed, and nothing it merely ran.
+  buildHelloDebInDebian = releaseTools.debBuild {
+    name = "hello";
+    inherit (hello) src;
+    diskImage = diskImages.debian13x86_64;
+    diskImageFormat = "qcow2";
+    meta.description = "GNU hello, built as a .deb";
+    postInstall = ''
+      dpkg-deb --contents $out/debs/*.deb > contents
+      grep -q '\./usr/bin/hello$' contents
+      if grep '\./nix/' contents; then
+        echo "the package picked up store paths" >&2
+        exit 1
+      fi
+    '';
+  };
+
   # RPM-based distros
   testFedora42Image = makeImageTestScript diskImages.fedora42x86_64;
   testFedora43Image = makeImageTestScript diskImages.fedora43x86_64;
