From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pidginPackages.purple-discord: unstable-2021-10-17 -> 0-unstable-2025-08-18
Date: Thu, 18 Sep 2025 03:27:48 +0000
Message-ID: <443942.patch.101b3476cc98@nixpkgs.nixlore.dev>
In-Reply-To: <443942@nixpkgs.nixlore.dev>
References: <443942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443942/commits/101b3476cc985a361c951fedbad48ade7970baca
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pidgin-plugins/purple-discord/default.nix | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-discord/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-discord/default.nix
index bda6c8455ad8..a00274783b5c 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-discord/default.nix
@@ -6,17 +6,20 @@
   gettext,
   pidgin,
   json-glib,
+  qrencode,
+  nss,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
   pname = "purple-discord";
-  version = "unstable-2021-10-17";
+  version = "0-unstable-2025-08-18";
 
   src = fetchFromGitHub {
     owner = "EionRobb";
     repo = "purple-discord";
-    rev = "b7ac72399218d2ce011ac84bb171b572560aa2d2";
-    sha256 = "0xvj9rdvgsvcr55sk9m40y07rchg699l1yr98xqwx7sc2sba3814";
+    rev = "a04cdf4f7f74dea826110e3b8a83fa11fcd484f0";
+    hash = "sha256-vCJnSvKgqmj0a5+vcGAJE5lVm+oYIUe+Xoo4SlPzxd8=";
   };
 
   nativeBuildInputs = [
@@ -26,16 +29,22 @@ stdenv.mkDerivation {
   buildInputs = [
     pidgin
     json-glib
+    qrencode
+    nss
   ];
 
   PKG_CONFIG_PURPLE_PLUGINDIR = "${placeholder "out"}/lib/purple-2";
   PKG_CONFIG_PURPLE_DATADIR = "${placeholder "out"}/share";
 
-  meta = with lib; {
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
     homepage = "https://github.com/EionRobb/purple-discord";
     description = "Discord plugin for Pidgin";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ sna ];
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ sna ];
   };
 }
