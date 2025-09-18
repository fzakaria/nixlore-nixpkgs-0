From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pidginPackages.purple-slack: 2020-09-22 -> 0-unstable-2025-07-27
Date: Thu, 18 Sep 2025 03:27:49 +0000
Message-ID: <443942.patch.78ee119c0b4e@nixpkgs.nixlore.dev>
In-Reply-To: <443942@nixpkgs.nixlore.dev>
References: <443942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443942/commits/78ee119c0b4e7fd757f975976c46f68893156093
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pidgin-plugins/purple-slack/default.nix   | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-slack/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-slack/default.nix
index 567b957c8aaa..4e9940eaab4b 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-slack/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-slack/default.nix
@@ -4,17 +4,18 @@
   fetchFromGitHub,
   pidgin,
   pkg-config,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
-  pname = "purple-slack-unstable";
-  version = "2020-09-22";
+  pname = "purple-slack";
+  version = "0-unstable-2025-07-27";
 
   src = fetchFromGitHub {
     owner = "dylex";
     repo = "slack-libpurple";
-    rev = "2e9fa028224b02e29473b1b998fc1e5f487e79ec";
-    sha256 = "1sksqshiwldd32k8jmiflp2pcax31ym6rypr4qa4v5vdn907g80m";
+    rev = "1115ec117bcddb38ee0ec649f139d04ab3b53942";
+    hash = "sha256-4UzWcUpf99rvwLXHEVBagzdR0++GQQ/1mJ4V2TJPAHw=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -23,11 +24,15 @@ stdenv.mkDerivation {
   PKG_CONFIG_PURPLE_PLUGINDIR = "${placeholder "out"}/lib/purple-2";
   PKG_CONFIG_PURPLE_DATAROOTDIR = "${placeholder "out"}/share";
 
-  meta = with lib; {
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
     homepage = "https://github.com/dylex/slack-libpurple";
     description = "Slack plugin for Pidgin";
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ eyjhb ];
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ eyjhb ];
   };
 }
