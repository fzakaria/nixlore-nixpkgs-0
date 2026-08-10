From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] appimage-run-tests: set pname and version
Date: Mon, 10 Aug 2026 10:38:08 +0000
Message-ID: <551089.patch.36d742247fc9@nixpkgs.nixlore.dev>
In-Reply-To: <551089@nixpkgs.nixlore.dev>
References: <551089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551089/commits/36d742247fc99dca4c21ffb408af497cc3f71ba2
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/appimage-run/test.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/appimage-run/test.nix b/pkgs/tools/package-management/appimage-run/test.nix
index 1888790810cc..5af8347f76fe 100644
--- a/pkgs/tools/package-management/appimage-run/test.nix
+++ b/pkgs/tools/package-management/appimage-run/test.nix
@@ -19,6 +19,9 @@ let
 in
 runCommand "appimage-run-tests"
   {
+    inherit (appimage-run) version;
+    pname = "appimage-run-tests";
+
     buildInputs = [
       appimage-run
       glibcLocales
@@ -43,7 +46,7 @@ runCommand "appimage-run-tests"
 
     # Verify desktop entry
     XDG_DATA_DIRS="${appimage-run}/share"
-    [[ "$(xdg-mime query default application/vnd.appimage)" == '${appimage-run.name}.desktop' ]]
+    [[ "$(xdg-mime query default application/vnd.appimage)" == '${appimage-run.pname}.desktop' ]]
 
     set +x
     touch $out
