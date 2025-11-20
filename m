From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sticky: 1.27 -> 1.28
Date: Thu, 20 Nov 2025 12:30:35 +0000
Message-ID: <463461.patch.d2d4d499cd0a@nixpkgs.nixlore.dev>
In-Reply-To: <463461@nixpkgs.nixlore.dev>
References: <463461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463461/commits/d2d4d499cd0ad9e6ee070cf0882ac416b5a6a212
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/sticky/compare/1.27...1.28
---
 pkgs/by-name/st/sticky/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/st/sticky/package.nix b/pkgs/by-name/st/sticky/package.nix
index 1e5910ba4e5d..666d6e24563a 100644
--- a/pkgs/by-name/st/sticky/package.nix
+++ b/pkgs/by-name/st/sticky/package.nix
@@ -11,18 +11,19 @@
   glib,
   gspell,
   gtk3,
+  xapp-symbolic-icons,
   gitUpdater,
 }:
 
 stdenv.mkDerivation rec {
   pname = "sticky";
-  version = "1.27";
+  version = "1.28";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "sticky";
     rev = version;
-    hash = "sha256-IuYRcvoUyY03aEclkiOmamjb/c/JaYYIoqKdcwDSY8Q=";
+    hash = "sha256-6CRkeJ2xuUs3viyYxnrgGFUIakK7ANyVpPZuwU486NM=";
   };
 
   postPatch = ''
@@ -51,14 +52,13 @@ stdenv.mkDerivation rec {
     python-xapp
   ];
 
-  dontWrapGApps = true;
-
   preFixup = ''
     buildPythonPath "$out $pythonPath"
 
-    wrapProgram $out/bin/sticky \
-      --prefix PYTHONPATH : "$program_PYTHONPATH" \
-      ''${gappsWrapperArgs[@]}
+    gappsWrapperArgs+=(
+      --prefix PYTHONPATH : "$program_PYTHONPATH"
+      --prefix XDG_DATA_DIRS : "${lib.makeSearchPath "share" [ xapp-symbolic-icons ]}"
+    )
   '';
 
   passthru = {
