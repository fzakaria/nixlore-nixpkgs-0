From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] recordbox: Inline glycin patch
Date: Sun, 18 Jan 2026 17:57:11 +0000
Message-ID: <481377.patch.0df3f73d70aa@nixpkgs.nixlore.dev>
In-Reply-To: <481377@nixpkgs.nixlore.dev>
References: <481377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481377/commits/0df3f73d70aa75859628e5243372427728a89d74
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are going to switch to a setup hook and this is the last user of the glycin 2 patch.

It probably does not work anyway because it uses glycin 3 loaders.
---
 .../li/libglycin/fix-glycin-paths.patch       | 24 -------------------
 pkgs/by-name/li/libglycin/package.nix         |  4 ----
 .../re/recordbox/fix-glycin-paths.patch       | 24 +++++++++++++++++++
 pkgs/by-name/re/recordbox/package.nix         | 11 +++++++--
 4 files changed, 33 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/li/libglycin/fix-glycin-paths.patch
 create mode 100644 pkgs/by-name/re/recordbox/fix-glycin-paths.patch

diff --git a/pkgs/by-name/li/libglycin/fix-glycin-paths.patch b/pkgs/by-name/li/libglycin/fix-glycin-paths.patch
deleted file mode 100644
index 27b4b1401588..000000000000
--- a/pkgs/by-name/li/libglycin/fix-glycin-paths.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/vendor/glycin/src/sandbox.rs b/vendor/glycin/src/sandbox.rs
-index 08db832..4f44b21 100644
---- a/vendor/glycin/src/sandbox.rs
-+++ b/vendor/glycin/src/sandbox.rs
-@@ -202,7 +202,7 @@ impl Sandbox {
- 
-                 args.push(self.exec());
- 
--                ("bwrap".into(), args, Some(seccomp_memfd))
-+                ("@bwrap@".into(), args, Some(seccomp_memfd))
-             }
-             SandboxMechanism::FlatpakSpawn => {
-                 let memory_limit = Self::memory_limit();
-@@ -299,8 +299,8 @@ impl Sandbox {
-                 "/",
-                 // Make /usr available as read only
-                 "--ro-bind",
--                "/usr",
--                "/usr",
-+                "/nix/store",
-+                "/nix/store",
-                 // Make tmpfs dev available
-                 "--dev",
-                 "/dev",
diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index ff497becdea5..0ee2b5a82b9b 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -113,10 +113,6 @@ stdenv.mkDerivation (finalAttrs: {
         updateLockfile
       ];
 
-    glycinPathsPatch = replaceVars ./fix-glycin-paths.patch {
-      bwrap = "${bubblewrap}/bin/bwrap";
-    };
-
     glycin3PathsPatch = replaceVars ./fix-glycin-3-paths.patch {
       bwrap = "${bubblewrap}/bin/bwrap";
     };
diff --git a/pkgs/by-name/re/recordbox/fix-glycin-paths.patch b/pkgs/by-name/re/recordbox/fix-glycin-paths.patch
new file mode 100644
index 000000000000..27b4b1401588
--- /dev/null
+++ b/pkgs/by-name/re/recordbox/fix-glycin-paths.patch
@@ -0,0 +1,24 @@
+diff --git a/vendor/glycin/src/sandbox.rs b/vendor/glycin/src/sandbox.rs
+index 08db832..4f44b21 100644
+--- a/vendor/glycin/src/sandbox.rs
++++ b/vendor/glycin/src/sandbox.rs
+@@ -202,7 +202,7 @@ impl Sandbox {
+ 
+                 args.push(self.exec());
+ 
+-                ("bwrap".into(), args, Some(seccomp_memfd))
++                ("@bwrap@".into(), args, Some(seccomp_memfd))
+             }
+             SandboxMechanism::FlatpakSpawn => {
+                 let memory_limit = Self::memory_limit();
+@@ -299,8 +299,8 @@ impl Sandbox {
+                 "/",
+                 // Make /usr available as read only
+                 "--ro-bind",
+-                "/usr",
+-                "/usr",
++                "/nix/store",
++                "/nix/store",
+                 // Make tmpfs dev available
+                 "--dev",
+                 "/dev",
diff --git a/pkgs/by-name/re/recordbox/package.nix b/pkgs/by-name/re/recordbox/package.nix
index 0678773dacd5..7f6a77a9b37f 100644
--- a/pkgs/by-name/re/recordbox/package.nix
+++ b/pkgs/by-name/re/recordbox/package.nix
@@ -3,12 +3,12 @@
   stdenv,
   appstream-glib,
   blueprint-compiler,
+  bubblewrap,
   cargo,
   dbus,
   desktop-file-utils,
   fetchFromGitea,
   glib,
-  libglycin,
   glycin-loaders,
   gst_all_1,
   gtk4,
@@ -21,12 +21,19 @@
   ninja,
   nix-update-script,
   pkg-config,
+  replaceVars,
   rustPlatform,
   rustc,
   sqlite,
   wrapGAppsHook4,
 }:
 
+let
+  glycinPathsPatch = replaceVars ./fix-glycin-paths.patch {
+    bwrap = "${bubblewrap}/bin/bwrap";
+  };
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "recordbox";
   version = "0.10.4";
@@ -91,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Dirty approach to add patches after cargoSetupPostUnpackHook
     # We should eventually use a cargo vendor patch hook instead
     pushd ../$(stripHash $cargoDeps)/glycin-2.*
-      patch -p3 < ${libglycin.passthru.glycinPathsPatch}
+      patch -p3 < ${glycinPathsPatch}
     popd
   '';
   preFixup = ''
