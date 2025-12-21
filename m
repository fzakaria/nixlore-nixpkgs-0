From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nezha: migrate to finalAttrs; refactor
Date: Sun, 21 Dec 2025 16:19:00 +0000
Message-ID: <473000.patch.90d69193eb86@nixpkgs.nixlore.dev>
In-Reply-To: <473000@nixpkgs.nixlore.dev>
References: <473000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473000/commits/90d69193eb86fba711809b4601ef37174afc70b2
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4398f9b09b5e8fae946600a72f86ebb2217d46c6)
---
 pkgs/by-name/ne/nezha/package.nix | 98 +++++++++++++++----------------
 1 file changed, 48 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/ne/nezha/package.nix b/pkgs/by-name/ne/nezha/package.nix
index c6c0a25d6243..c1e4c6a610c9 100644
--- a/pkgs/by-name/ne/nezha/package.nix
+++ b/pkgs/by-name/ne/nezha/package.nix
@@ -13,70 +13,68 @@
 }:
 
 let
-  pname = "nezha";
-  version = "1.14.9";
-
   frontendName = lib.removePrefix "nezha-theme-";
 
   frontend-templates =
     let
-      mkTemplate = theme: {
-        path = "${frontendName theme.pname}-dist";
-        name = frontendName theme.pname;
-        repository = theme.meta.homepage;
-        author = theme.src.owner;
-        version = theme.version;
-        is_official = false;
-        is_admin = false;
-      };
+      mkTemplate =
+        theme: extra:
+        {
+          path = "${frontendName theme.pname}-dist";
+          name = frontendName theme.pname;
+          repository = theme.meta.homepage or "";
+          author = theme.src.owner or "";
+          version = theme.version;
+          is_official = false;
+          is_admin = false;
+        }
+        // extra;
+
+      officialThemes = [
+        (mkTemplate nezha-theme-admin {
+          name = "OfficialAdmin";
+          is_admin = true;
+          is_official = true;
+        })
+        (mkTemplate nezha-theme-user {
+          name = "Official";
+          is_official = true;
+        })
+      ];
+
+      communityThemes = map (t: mkTemplate t { }) withThemes;
     in
-    (formats.yaml { }).generate "frontend-templates.yaml" (
-      [
-        (
-          mkTemplate nezha-theme-admin
-          // {
-            name = "OfficialAdmin";
-            is_admin = true;
-            is_official = true;
-          }
-        )
-        (
-          mkTemplate nezha-theme-user
-          // {
-            name = "Official";
-            is_official = true;
-          }
-        )
-      ]
-      ++ map mkTemplate withThemes
-    );
+    (formats.yaml { }).generate "frontend-templates.yaml" (officialThemes ++ communityThemes);
 in
-buildGoModule {
-  inherit pname version;
+buildGoModule (finalAttrs: {
+  pname = "nezha";
+  version = "1.14.10";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "nezha";
-    tag = "v${version}";
-    hash = "sha256-q4LxqoelZ0Haz8rArINOPvopQQKGnkqIMZ2INo/2C3c=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tgjLkNSNEQCJP1/Pcgfldl5DGQnzca6KMrqEjl45ex4=";
   };
 
   proxyVendor = true;
 
-  prePatch = ''
-    rm -rf cmd/dashboard/*-dist
-
-    cp ${frontend-templates} service/singleton/frontend-templates.yaml
-  ''
-  + lib.concatStringsSep "\n" (
-    map (theme: "cp -r ${theme} cmd/dashboard/${frontendName theme.pname}-dist") (
-      [
+  prePatch =
+    let
+      allThemes = [
         nezha-theme-admin
         nezha-theme-user
       ]
-      ++ withThemes
-    )
-  );
+      ++ withThemes;
+
+      installThemeCmd = theme: "cp -r ${theme} cmd/dashboard/${frontendName theme.pname}-dist";
+    in
+    ''
+      rm -rf cmd/dashboard/*-dist
+
+      cp ${frontend-templates} service/singleton/frontend-templates.yaml
+      ${lib.concatMapStringsSep "\n" installThemeCmd allThemes}
+    '';
 
   patches = [
     # Nezha originally used ipinfo.mmdb to provide geoip query feature.
@@ -100,7 +98,7 @@ buildGoModule {
 
   ldflags = [
     "-s"
-    "-X github.com/nezhahq/nezha/service/singleton.Version=${version}"
+    "-X github.com/nezhahq/nezha/service/singleton.Version=${finalAttrs.version}"
   ];
 
   checkFlags = "-skip=^TestSplitDomainSOA$";
@@ -120,9 +118,9 @@ buildGoModule {
   meta = {
     description = "Self-hosted, lightweight server and website monitoring and O&M tool";
     homepage = "https://github.com/nezhahq/nezha";
-    changelog = "https://github.com/nezhahq/nezha/releases/tag/v${version}";
+    changelog = "https://github.com/nezhahq/nezha/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ moraxyc ];
     mainProgram = "nezha";
   };
-}
+})
