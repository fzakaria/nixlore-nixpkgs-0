From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lifeograph: 3.0.4 -> 3.1.3
Date: Tue, 28 Jul 2026 13:13:29 +0000
Message-ID: <546684.patch.a4bee9ce6a5d@nixpkgs.nixlore.dev>
In-Reply-To: <546684@nixpkgs.nixlore.dev>
References: <546684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546684/commits/a4bee9ce6a5d101792470f012957aede5418add5
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lifeograph/package.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/lifeograph/package.nix b/pkgs/by-name/li/lifeograph/package.nix
index 5542cc8815ce..f93c092cc214 100644
--- a/pkgs/by-name/li/lifeograph/package.nix
+++ b/pkgs/by-name/li/lifeograph/package.nix
@@ -1,47 +1,51 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchFromGitLab,
   pkg-config,
   meson,
   ninja,
   wrapGAppsHook4,
   enchant,
   gtkmm4,
-  libchamplain_libsoup3,
   libgcrypt,
+  gtk3,
   shared-mime-info,
   libshumate,
-  gitUpdater,
+  nix-update-script,
+  python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lifeograph";
-  version = "3.0.4";
+  version = "3.1.3";
 
-  src = fetchgit {
-    url = "https://git.launchpad.net/lifeograph";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-Zo3bMIAao055YhhIFR8AH43lMi6T82PrcYR3Cis/yK0=";
+  src = fetchFromGitLab {
+    owner = "bilheps";
+    repo = "lifeograph";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EliJ77EoPDE78UNtfsyeQRMB1VlBuh70KblZYgcz1mU=";
   };
 
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
+    gtk3 # for gtk-update-icon-cache (meson post-install script)
     shared-mime-info # for update-mime-database
     wrapGAppsHook4
+    python3.pkgs.pybind11
   ];
 
   buildInputs = [
     libgcrypt
     enchant
     gtkmm4
-    libchamplain_libsoup3
     libshumate
+    python3
   ];
 
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://lifeograph.sourceforge.net/doku.php?id=start";
