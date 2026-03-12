From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] libtypec: modernize
Date: Thu, 12 Mar 2026 13:20:29 +0000
Message-ID: <499258.patch.e218805ef25c@nixpkgs.nixlore.dev>
In-Reply-To: <499258@nixpkgs.nixlore.dev>
References: <499258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499258/commits/e218805ef25c53aa6acc31032eea41895513b7a6
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtypec/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libtypec/package.nix b/pkgs/by-name/li/libtypec/package.nix
index 74f6dea699a4..01cf1083bbf8 100644
--- a/pkgs/by-name/li/libtypec/package.nix
+++ b/pkgs/by-name/li/libtypec/package.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "libtypec";
-    repo = pname;
-    rev = "${pname}-${version}";
+    repo = "libtypec";
+    tag = "${pname}-${version}";
     hash = "sha256-XkT0bgBjoJTAFa9NLZdzbJSpchiXxKjeu88PeT/AlPY=";
   };
 
@@ -49,15 +49,15 @@ stdenv.mkDerivation rec {
   # Don't propagate out to the dev output to avoid pulling in GUI dependencies
   propagatedBuildOutputs = [ "lib" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/libtypec/libtypec";
     description = "generic diagnostic tool interface for usb-c ports";
     longDescription = "libtypec is aimed to provide a generic interface abstracting all platform complexity for user space to develop tools for efficient USB-C port management. The library can also enable development of diagnostic and debug tools to debug system issues around USB-C/USB PD topology.";
-    platforms = platforms.linux;
-    license = with licenses; [
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [
       mit
       gpl2Only
     ];
-    maintainers = with maintainers; [ johnazoidberg ];
+    maintainers = with lib.maintainers; [ johnazoidberg ];
   };
 }
