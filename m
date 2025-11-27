From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.elementary-monitor: 8.0.0 -> 8.0.1
Date: Thu, 27 Nov 2025 17:41:55 +0000
Message-ID: <465688.patch.a9e821924ab6@nixpkgs.nixlore.dev>
In-Reply-To: <465688@nixpkgs.nixlore.dev>
References: <465688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465688/commits/a9e821924ab61ab428c469fd89574a5fece65f09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/monitor/compare/8.0.0...8.0.1
---
 .../pantheon/apps/elementary-monitor/default.nix     | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-monitor/default.nix b/pkgs/desktops/pantheon/apps/elementary-monitor/default.nix
index bc03018529f3..b768abcd1008 100644
--- a/pkgs/desktops/pantheon/apps/elementary-monitor/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-monitor/default.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "elementary-monitor";
-  version = "8.0.0";
+  version = "8.0.1";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "monitor";
     tag = finalAttrs.version;
-    hash = "sha256-pFyDC22YzThHPElBt/JjFP1A8hoCw9QoIjS2Re8Se9w=";
+    hash = "sha256-VlyIK7UJEHw7vvc9WEHooPSPl8OQ5ZcBrjtYrI3Qx/w=";
   };
 
   strictDeps = true;
@@ -70,14 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [ "-Dindicator-wingpanel=enabled" ];
 
-  postPatch = ''
-    # Fix build with Vala 0.56.18
-    # https://github.com/elementary/monitor/issues/444
-    for i in $(find src/Resources -type f -name "*.vala"); do
-      substituteInPlace $i --replace-warn "[Compact]" ""
-    done
-  '';
-
   passthru = {
     updateScript = nix-update-script { };
   };
