From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waydroid-helper: bump to fuse3
Date: Fri, 05 Jun 2026 10:33:33 +0000
Message-ID: <528340.patch.4ef2ebdc7291@nixpkgs.nixlore.dev>
In-Reply-To: <528340@nixpkgs.nixlore.dev>
References: <528340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528340/commits/4ef2ebdc7291b849c43bb84b53049a416fae290c
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid-helper/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
index 4ff9b33fb448..828e9caf19c9 100644
--- a/pkgs/by-name/wa/waydroid-helper/package.nix
+++ b/pkgs/by-name/wa/waydroid-helper/package.nix
@@ -17,12 +17,12 @@
   android-tools,
   e2fsprogs,
   fakeroot,
-  fuse,
   libadwaita,
   libxml2,
   systemd,
   unzip,
   nix-update-script,
+  fetchpatch,
 }:
 
 let
@@ -40,6 +40,15 @@ python3Packages.buildPythonApplication {
   inherit version src;
   pyproject = false; # uses meson
 
+  patches = [
+    # remove for next release
+    (fetchpatch {
+      name = "USE_UMOUNT_NOT_FUSERMOUNT";
+      url = "https://github.com/waydroid-helper/waydroid-helper/commit/eb8ccf7a276f95b31972edbd063245704b2b5b2e.patch";
+      hash = "sha256-z0PWBZTox3RpPCm8/fGYEukU0v41U7/TFcYE0Ec5Zeg=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace dbus/meson.build \
       --replace-fail "dbus_policy_dir," "'$out/share/dbus-1/system.d'," \
@@ -99,7 +108,6 @@ python3Packages.buildPythonApplication {
         bindfs
         e2fsprogs
         fakeroot
-        fuse
         unzip
       ]
     }"
