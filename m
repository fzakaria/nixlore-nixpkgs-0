From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wike: 3.1.3 -> 3.2.0; fix wike-sp
Date: Sat, 13 Dec 2025 01:51:48 +0000
Message-ID: <470324.patch.d289043eae3b@nixpkgs.nixlore.dev>
In-Reply-To: <470324@nixpkgs.nixlore.dev>
References: <470324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470324/commits/d289043eae3bfa1c1b5e6227094220219f985918
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wike/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wi/wike/package.nix b/pkgs/by-name/wi/wike/package.nix
index c6864bfc8d79..b01cd436151a 100644
--- a/pkgs/by-name/wi/wike/package.nix
+++ b/pkgs/by-name/wi/wike/package.nix
@@ -20,14 +20,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "wike";
-  version = "3.1.3";
+  version = "3.2.0";
   pyproject = false; # built with meson
 
   src = fetchFromGitHub {
     owner = "hugolabe";
     repo = "Wike";
     tag = version;
-    hash = "sha256-+N9yhzIErFc0z/2JqEtit02GZKqo11viGCLoyQxtxBU=";
+    hash = "sha256-4J23dUK844ZYQp9LAvaQgN2cnGaPt7eWGOFSAe7WRH8=";
   };
 
   nativeBuildInputs = [
@@ -58,8 +58,9 @@ python3Packages.buildPythonApplication rec {
   dontWrapGApps = true;
   preFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-
-    patchShebangs --update $out/share/wike/wike-sp
+  '';
+  postFixup = ''
+    wrapPythonProgramsIn "$out/share/wike" "$out $pythonPath"
   '';
 
   passthru = {
@@ -68,7 +69,7 @@ python3Packages.buildPythonApplication rec {
 
   meta = {
     description = "Wikipedia Reader for the GNOME Desktop";
-    homepage = "https://github.com/hugolabe/Wike";
+    homepage = "https://hugolabe.github.io/Wike";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ samalws ];
