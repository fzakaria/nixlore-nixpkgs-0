From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pantheon.gala: 8.3.0 -> 8.4.0
Date: Wed, 03 Dec 2025 15:29:03 +0000
Message-ID: <467512.patch.f86dca8eea8d@nixpkgs.nixlore.dev>
In-Reply-To: <467512@nixpkgs.nixlore.dev>
References: <467512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467512/commits/f86dca8eea8d7ddee65ce8c20fdcce829da6d763
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/gala/compare/8.3.0...8.4.0
---
 pkgs/desktops/pantheon/desktop/gala/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/pantheon/desktop/gala/default.nix b/pkgs/desktops/pantheon/desktop/gala/default.nix
index 61d6d2775542..85fcbce21c47 100644
--- a/pkgs/desktops/pantheon/desktop/gala/default.nix
+++ b/pkgs/desktops/pantheon/desktop/gala/default.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gala";
-  version = "8.3.0";
+  version = "8.4.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "gala";
     tag = version;
-    hash = "sha256-omsAOOZCQINLTZQg3Sew+p84jv8+R2cHSVtcHFIeUBI=";
+    hash = "sha256-Tb6+NfJ2/WRJb3R/W8oBJ5HIT8vwQUxiwqKul2hzlXY=";
   };
 
   depsBuildBuild = [ pkg-config ];
@@ -71,11 +71,6 @@ stdenv.mkDerivation rec {
       --replace-fail "conf.set('PLUGINDIR', plugins_dir)" "conf.set('PLUGINDIR','/run/current-system/sw/lib/gala/plugins')"
   '';
 
-  mesonFlags = [
-    # https://github.com/elementary/gala/commit/1e75d2a4b42e0d853fd474e90f1a52b0bcd0f690
-    "-Dold-icon-groups=true"
-  ];
-
   passthru = {
     updateScript = nix-update-script { };
   };
