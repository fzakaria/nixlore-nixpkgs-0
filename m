From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] vmTools: add Fedora 44 (x86_64) disk image
Date: Wed, 07 Oct 2026 23:44:03 +0000
Message-ID: <571542.patch.47c05b8dac34@nixpkgs.nixlore.dev>
In-Reply-To: <571542@nixpkgs.nixlore.dev>
References: <571542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571542/commits/47c05b8dac34dc6c92121a57a5d7e51d4823a729
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 doc/build-helpers/special/vm-tools.section.md |  1 +
 pkgs/build-support/vm/default.nix             | 19 +++++++++++++++++++
 pkgs/build-support/vm/test.nix                |  1 +
 3 files changed, 21 insertions(+)

diff --git a/doc/build-helpers/special/vm-tools.section.md b/doc/build-helpers/special/vm-tools.section.md
index 50d21b228ae0..ab46d3240798 100644
--- a/doc/build-helpers/special/vm-tools.section.md
+++ b/doc/build-helpers/special/vm-tools.section.md
@@ -111,6 +111,7 @@ A set of functions that build a predefined set of minimal Linux distributions im
 * Fedora
   * `fedora42x86_64`
   * `fedora43x86_64`
+  * `fedora44x86_64`
 * Rocky Linux
   * `rocky9x86_64`
   * `rocky10x86_64`
diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index fdd10e2b5b7b..db3e37d256bf 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1062,6 +1062,25 @@ let
       unifiedSystemDir = true;
     };
 
+    fedora44x86_64 = {
+      name = "fedora-44-x86_64";
+      fullName = "Fedora 44 (x86_64)";
+      packagesList = fetchurl {
+        url = "https://dl.fedoraproject.org/pub/fedora/linux/releases/44/Everything/x86_64/os/repodata/c48e47563bbf65b996c95caf4a608223f982c314cab637e6ab87dd1df67b9d26-primary.xml.zst";
+        hash = "sha256-xI5HVju/ZbmWyVyvSmCCI/mCwxTKtjfmq4fdHfZ7nSY=";
+      };
+      urlPrefix = "https://dl.fedoraproject.org/pub/fedora/linux/releases/44/Everything/x86_64/os";
+      archs = [
+        "noarch"
+        "x86_64"
+      ];
+      packages = commonFedoraPackages ++ [
+        "gpgverify"
+        "rpm-plugin-selinux"
+      ];
+      unifiedSystemDir = true;
+    };
+
     # Rocky Linux's /pub/rocky/9/ URL is rolling and changes with each minor release. We use the
     # vault instead, which provides stable URLs for specific minor versions.
     rocky9x86_64 = {
diff --git a/pkgs/build-support/vm/test.nix b/pkgs/build-support/vm/test.nix
index de9042ba18c6..2b0690735a95 100644
--- a/pkgs/build-support/vm/test.nix
+++ b/pkgs/build-support/vm/test.nix
@@ -66,6 +66,7 @@ in
   # RPM-based distros
   testFedora42Image = makeImageTestScript diskImages.fedora42x86_64;
   testFedora43Image = makeImageTestScript diskImages.fedora43x86_64;
+  testFedora44Image = makeImageTestScript diskImages.fedora44x86_64;
   testRocky9Image = makeImageTestScript diskImages.rocky9x86_64;
   testRocky10Image = makeImageTestScript diskImages.rocky10x86_64;
   testAlma9Image = makeImageTestScript diskImages.alma9x86_64;
