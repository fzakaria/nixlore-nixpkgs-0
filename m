From: "Undying Soul" <undyingsoul.mc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wingedit: init at 3.3.2
Date: Wed, 22 Apr 2026 02:49:25 +0000
Message-ID: <512238.patch.a486d30a7a0f@nixpkgs.nixlore.dev>
In-Reply-To: <512238@nixpkgs.nixlore.dev>
References: <512238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512238/commits/a486d30a7a0f9cbcb636ace5d4e329538fedc9cc
X-GitHub-Login: UndyingSoul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/midas/wingedit.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/audio/midas/wingedit.nix

diff --git a/pkgs/applications/audio/midas/wingedit.nix b/pkgs/applications/audio/midas/wingedit.nix
new file mode 100644
index 000000000000..e989cddca5ee
--- /dev/null
+++ b/pkgs/applications/audio/midas/wingedit.nix
@@ -0,0 +1,20 @@
+{ lib, callPackage, ... }@args:
+
+callPackage ./generic.nix (
+  args
+  // rec {
+    brand = "Behringer";
+    type = "WING";
+    version = "3.3.2";
+    url =
+      let
+        lower = lib.strings.toLower type;
+        cap =
+          (lib.strings.toUpper (builtins.substring 0 1 lower))
+          + (builtins.substring 1 (builtins.stringLength lower - 1) lower);
+      in
+      "https://cdn-media.empowertribe.com/54ca5aa1529e442b977a9b77bc81c458/${cap}-Edit_LINUX_${version}.tar.gz";
+    hash = "sha256-MAhYfjErJTDwJKt3JN7J1w2e3QAy1fmgwGIJwtNETkE=";
+    homepage = "https://www.behringer.com/en/products/0603-afc";
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f70b152c560..a2cdb8365b41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10795,6 +10795,8 @@ with pkgs;
 
   x32edit = callPackage ../applications/audio/midas/x32edit.nix { };
 
+  wingedit = callPackage ../applications/audio/midas/wingedit.nix { };
+
   kodiPackages = recurseIntoAttrs (kodi.packages);
 
   kodi = callPackage ../applications/video/kodi {
