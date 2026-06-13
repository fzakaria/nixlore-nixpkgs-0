From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kbfs: migrate to by-name
Date: Sat, 13 Jun 2026 14:34:27 +0000
Message-ID: <531385.patch.3bb3f4524985@nixpkgs.nixlore.dev>
In-Reply-To: <531385@nixpkgs.nixlore.dev>
References: <531385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531385/commits/3bb3f452498557f0c0cb402ab350d732b507d21c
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
index d1482fdc98b6..0ee3927c72ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2330,8 +2330,6 @@ with pkgs;
 
   keybase = callPackage ../tools/security/keybase { };
 
-  kbfs = callPackage ../tools/security/keybase/kbfs.nix { };
-
   kbdVlock = callPackage ../by-name/kb/kbd/package.nix { withVlock = true; };
 
   keycloakPlugins = recurseIntoAttrs keycloak.plugins;
