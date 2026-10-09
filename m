From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] phosh-mobile-settings: 0.54.0 -> 0.59.0
Date: Fri, 09 Oct 2026 23:12:12 +0000
Message-ID: <572284.patch.053da36408e3@nixpkgs.nixlore.dev>
In-Reply-To: <572284@nixpkgs.nixlore.dev>
References: <572284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572284/commits/053da36408e3a69846c06217c1b9a65843b508dc
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../phosh/phosh-mobile-settings.nix           | 30 ++++++++++---------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
index 37701af95bcc..df67aaab365f 100644
--- a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
+++ b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
@@ -1,5 +1,7 @@
 {
+  accountsservice,
   appstream,
+  cmake,
   desktop-file-utils,
   feedbackd,
   fetchFromGitLab,
@@ -21,13 +23,16 @@
   meson,
   mobile-broadband-provider-info,
   modemmanager,
+  networkmanager,
   ninja,
   nix-update-script,
   nixosTests,
   phoc,
   phosh,
   pkg-config,
+  polkit,
   stdenv,
+  stevia,
   wayland-protocols,
   wayland-scanner,
   wrapGAppsHook4,
@@ -41,33 +46,27 @@ let
     repo = "libgnome-volume-control";
     rev = "d2442f455844e5292cb4a74ffc66ecc8d7595a9f";
     hash = "sha256-10n441b7m/mvQRdrmEsxGxqjKUWzjGvnzJy256NZN5s=";
-    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
-    forceFetchGit = true;
   };
   # Derived from subprojects/glibcellbroadcast.wrap
   libcellbroadcast = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "devrtz";
     repo = "cellbroadcastd";
-    tag = "v0.0.2";
-    hash = "sha256-rs9MoC54sVrs3HK0cbX4msYWA63y+DlDOZ5LboVtW9Y=";
-    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
-    forceFetchGit = true;
+    tag = "v0.0.3";
+    hash = "sha256-QMx/E631aWJIwvRDbzyrO9K+7xdd54ZbiE4Eoune3Co=";
   };
   # Derived from subprojects/libcellbroadcast/subprojects/gvdb.wrap
   gvdb = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "gvdb";
-    rev = "4758f6fb7f889e074e13df3f914328f3eecb1fd3";
-    hash = "sha256-4mqoHPlrMPenoGPwDqbtv4/rJ/uq9Skcm82pRvOxNIk=";
-    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
-    forceFetchGit = true;
+    rev = "c6f2359cc1d00f16e0a0e2527fa0bc1882b8b5ab";
+    hash = "sha256-FQPctq+fj6du0sBawaJxtO0PRO0KIHHhdA2jh24Yacw=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "phosh-mobile-settings";
-  version = "0.54.0";
+  version = "0.59.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -75,9 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Phosh";
     repo = "phosh-mobile-settings";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TuwxzzalNhNJwPmmPJmxsHebzksPYv8jV6K0vYntQIw=";
-    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
-    forceFetchGit = true;
+    hash = "sha256-3n/HIaN3sibnhTXqFlHVvtdtmtiQ5X+/a7hn0+6iJ/E=";
   };
 
   nativeBuildInputs = [
@@ -93,6 +90,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    accountsservice
+    cmake
     desktop-file-utils
     feedbackd
     gmobile
@@ -109,7 +108,10 @@ stdenv.mkDerivation (finalAttrs: {
     lm_sensors
     mobile-broadband-provider-info
     modemmanager
+    networkmanager
     phoc
+    polkit
+    stevia
     wayland-protocols
   ];
 
