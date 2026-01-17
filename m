From: "lonnetkirisame" <szfsy06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] format:fix nix language lint
Date: Sat, 17 Jan 2026 13:11:02 +0000
Message-ID: <481022.patch.4f7d573f45c8@nixpkgs.nixlore.dev>
In-Reply-To: <481022@nixpkgs.nixlore.dev>
References: <481022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481022/commits/4f7d573f45c8112f91752573e756dd62a6fc8185
X-GitHub-Login: KirisameLonnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/karchive/default.nix      |  5 ++++-
 pkgs/kde/frameworks/kfilemetadata/default.nix |  3 ++-
 pkgs/kde/frameworks/kio/default.nix           |  3 ++-
 pkgs/kde/frameworks/kwallet/default.nix       |  3 ++-
 pkgs/kde/gear/kdeconnect-kde/default.nix      |  6 ++++--
 pkgs/kde/lib/mk-kde-derivation.nix            | 21 +++++++++++++------
 6 files changed, 29 insertions(+), 12 deletions(-)

diff --git a/pkgs/kde/frameworks/karchive/default.nix b/pkgs/kde/frameworks/karchive/default.nix
index 22221f105768..9bea05e445f4 100644
--- a/pkgs/kde/frameworks/karchive/default.nix
+++ b/pkgs/kde/frameworks/karchive/default.nix
@@ -12,5 +12,8 @@ mkKdeDerivation {
     qttools
     pkg-config
   ];
-  extraBuildInputs = [ xz bzip2 ];
+  extraBuildInputs = [
+    xz
+    bzip2
+  ];
 }
diff --git a/pkgs/kde/frameworks/kfilemetadata/default.nix b/pkgs/kde/frameworks/kfilemetadata/default.nix
index c4a0f92c9a75..302cbc2466e3 100644
--- a/pkgs/kde/frameworks/kfilemetadata/default.nix
+++ b/pkgs/kde/frameworks/kfilemetadata/default.nix
@@ -26,7 +26,8 @@ mkKdeDerivation {
     kconfig
     kdegraphics-mobipocket
     libappimage
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     attr
   ];
 }
diff --git a/pkgs/kde/frameworks/kio/default.nix b/pkgs/kde/frameworks/kio/default.nix
index 5245f58f5767..f3c784b09389 100644
--- a/pkgs/kde/frameworks/kio/default.nix
+++ b/pkgs/kde/frameworks/kio/default.nix
@@ -20,7 +20,8 @@ mkKdeDerivation {
     qt5compat
     qttools
     kauth
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     acl
     attr
   ];
diff --git a/pkgs/kde/frameworks/kwallet/default.nix b/pkgs/kde/frameworks/kwallet/default.nix
index 6f48d7a30470..bd4019eed16f 100644
--- a/pkgs/kde/frameworks/kwallet/default.nix
+++ b/pkgs/kde/frameworks/kwallet/default.nix
@@ -19,7 +19,8 @@ mkKdeDerivation {
     gpgme
     libgcrypt
     libsecret
-  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     kdoctools
   ];
 
diff --git a/pkgs/kde/gear/kdeconnect-kde/default.nix b/pkgs/kde/gear/kdeconnect-kde/default.nix
index f567bf8ab0ce..b87355827aaa 100644
--- a/pkgs/kde/gear/kdeconnect-kde/default.nix
+++ b/pkgs/kde/gear/kdeconnect-kde/default.nix
@@ -19,7 +19,8 @@ mkKdeDerivation {
     (replaceVars ./hardcode-sshfs-path.patch {
       sshfs = lib.getExe sshfs;
     })
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Fixes macOS build by disabling incompatible D-Bus interfaces, plugins, and tests
     ./darwin-compatibility.patch
   ];
@@ -41,7 +42,8 @@ mkKdeDerivation {
   extraBuildInputs = [
     qtconnectivity
     qtmultimedia
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     wayland
     wayland-protocols
     libfakekey
diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 0f05b6b4b2de..846d5f031e86 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -109,16 +109,20 @@ let
 
   filteredDepNames = builtins.filter (
     dep:
-    !(builtins.elem dep excludeDependencies)
-    && !(builtins.elem dep darwinExcludedDeps)
+    dep != null && !(builtins.elem dep excludeDependencies) && !(builtins.elem dep darwinExcludedDeps)
   ) depNames;
 
   filteredExtraBuildInputs =
     if stdenv.hostPlatform.isDarwin then
       lib.filter (
         drv:
-        let name = lib.getName drv; in
-        name != "qtwayland" && name != "kdoctools"
+        drv != null
+        && (
+          let
+            name = lib.getName drv;
+          in
+          name != "qtwayland" && name != "kdoctools"
+        )
       ) extraBuildInputs
     else
       extraBuildInputs;
@@ -127,8 +131,13 @@ let
     if stdenv.hostPlatform.isDarwin then
       lib.filter (
         drv:
-        let name = lib.getName drv; in
-        name != "qtwayland" && name != "kdoctools"
+        drv != null
+        && (
+          let
+            name = lib.getName drv;
+          in
+          name != "qtwayland" && name != "kdoctools"
+        )
       ) extraPropagatedBuildInputs
     else
       extraPropagatedBuildInputs;
