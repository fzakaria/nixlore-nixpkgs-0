From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modrinth-app: fix build
Date: Tue, 14 Jul 2026 20:57:21 +0000
Message-ID: <541942.patch.aa2a86bb217d@nixpkgs.nixlore.dev>
In-Reply-To: <541942@nixpkgs.nixlore.dev>
References: <541942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541942/commits/aa2a86bb217d7bb899e5b8570ffa237222ca00c6
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrap ModrinthApp explicitly with the generated GApps arguments from
symlinkJoin's postBuild, which does not run the regular fixup phases.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/by-name/mo/modrinth-app/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
index 7772da261cd1..d7e70754ec72 100644
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -41,6 +41,8 @@ symlinkJoin {
 
   strictDeps = true;
 
+  dontWrapGApps = true;
+
   nativeBuildInputs = [
     glib
     wrapGAppsHook3
@@ -91,7 +93,7 @@ symlinkJoin {
 
     glibPostInstallHook
     gappsWrapperArgsHook
-    wrapGAppsHook
+    wrapProgram "$out/bin/ModrinthApp" "''${gappsWrapperArgs[@]}"
   '';
 
   meta = {
