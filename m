From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xed-editor: 3.8.4 -> 3.8.5
Date: Mon, 24 Nov 2025 14:02:16 +0000
Message-ID: <464587.patch.0b51b3bec09d@nixpkgs.nixlore.dev>
In-Reply-To: <464587@nixpkgs.nixlore.dev>
References: <464587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464587/commits/0b51b3bec09d0818f46c2e86f2d82d301648a79f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/xed/compare/3.8.4...3.8.5
---
 pkgs/by-name/xe/xed-editor/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xed-editor/package.nix b/pkgs/by-name/xe/xed-editor/package.nix
index a9aa21391afd..89a4b75fb664 100644
--- a/pkgs/by-name/xe/xed-editor/package.nix
+++ b/pkgs/by-name/xe/xed-editor/package.nix
@@ -10,6 +10,7 @@
   gtksourceview4,
   gspell,
   xapp,
+  xapp-symbolic-icons,
   pkg-config,
   python3,
   meson,
@@ -22,13 +23,13 @@
 
 stdenv.mkDerivation rec {
   pname = "xed-editor";
-  version = "3.8.4";
+  version = "3.8.5";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xed";
     rev = version;
-    hash = "sha256-pI9gjAA5dn0QwZKGungQ1xpQJmnfCxmqWR0VBEQ5v84=";
+    hash = "sha256-iPD9SawHA0bwnZvC+IyMq9cFE1YOYLISehUJjTXiqGw=";
   };
 
   patches = [
@@ -64,6 +65,12 @@ stdenv.mkDerivation rec {
     xapp
   ];
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${lib.makeSearchPath "share" [ xapp-symbolic-icons ]}"
+    )
+  '';
+
   doInstallCheck = true;
   versionCheckProgram = "${placeholder "out"}/bin/xed";
 
