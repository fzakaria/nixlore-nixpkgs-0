From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/24] kbfs: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:01 +0000
Message-ID: <514031.patch.7b8b96de993c@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/7b8b96de993c966f43a705da6e2c82cf2cbef987
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kb/kbfs/package.nix     | 37 ++++++++++++++++++++++++++++
 pkgs/tools/security/keybase/kbfs.nix | 37 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 37 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/kb/kbfs/package.nix
 delete mode 100644 pkgs/tools/security/keybase/kbfs.nix

diff --git a/pkgs/by-name/kb/kbfs/package.nix b/pkgs/by-name/kb/kbfs/package.nix
new file mode 100644
index 000000000000..5353aa455aee
--- /dev/null
+++ b/pkgs/by-name/kb/kbfs/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  keybase,
+}:
+
+buildGoModule {
+  pname = "kbfs";
+
+  inherit (keybase) src version vendorHash;
+
+  modRoot = "go";
+  subPackages = [
+    "kbfs/kbfsfuse"
+    "kbfs/redirector"
+    "kbfs/kbfsgit/git-remote-keybase"
+  ];
+
+  tags = [ "production" ];
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    homepage = "https://keybase.io/docs/kbfs";
+    description = "Keybase filesystem";
+    maintainers = with lib.maintainers; [
+      avaq
+      rvolosatovs
+      bennofs
+      np
+      shofius
+    ];
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/tools/security/keybase/kbfs.nix b/pkgs/tools/security/keybase/kbfs.nix
deleted file mode 100644
index 5353aa455aee..000000000000
--- a/pkgs/tools/security/keybase/kbfs.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  keybase,
-}:
-
-buildGoModule {
-  pname = "kbfs";
-
-  inherit (keybase) src version vendorHash;
-
-  modRoot = "go";
-  subPackages = [
-    "kbfs/kbfsfuse"
-    "kbfs/redirector"
-    "kbfs/kbfsgit/git-remote-keybase"
-  ];
-
-  tags = [ "production" ];
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    homepage = "https://keybase.io/docs/kbfs";
-    description = "Keybase filesystem";
-    maintainers = with lib.maintainers; [
-      avaq
-      rvolosatovs
-      bennofs
-      np
-      shofius
-    ];
-    license = lib.licenses.bsd3;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e67f3134d8c..eed31299c98f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2530,8 +2530,6 @@ with pkgs;
 
   keybase = callPackage ../tools/security/keybase { };
 
-  kbfs = callPackage ../tools/security/keybase/kbfs.nix { };
-
   kbdVlock = callPackage ../by-name/kb/kbd/package.nix { withVlock = true; };
 
   keybase-gui = callPackage ../tools/security/keybase/gui.nix { };
