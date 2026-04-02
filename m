From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] mozc: update FOD hash, drop rm for no longer present path
Date: Thu, 02 Apr 2026 19:50:09 +0000
Message-ID: <506108.patch.73dced76249c@nixpkgs.nixlore.dev>
In-Reply-To: <506108@nixpkgs.nixlore.dev>
References: <506108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506108/commits/73dced76249c39a3539089353bc2cdec26b02e87
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
index 60335d647f60..06e7412c386b 100644
--- a/pkgs/by-name/mo/mozc/package.nix
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -47,13 +47,13 @@ buildBazelPackage rec {
   bazel = bazel_7;
 
   fetchAttrs = {
-    hash = lib.fakeHash; # "sha256-G05vlHiOJp4rvQBUj2ffRBuWBA/lpJju8CLiopYJckE=";
+    hash = "sha256-e5/SvGs8O4MzWMHHWGRokL5H5n3nwhMK18S7cIOQBbs=";
 
     preInstall = ''
       # Remove zip code data. It will be replaced with jp-zip-codes from nixpkgs
       rm -rv "$bazelOut"/external/zip_code_{jigyosyo,ken_all}
       # Remove references to buildInputs
-      rm -rv "$bazelOut"/external/{ibus,qt_linux}
+      rm -rv "$bazelOut"/external/qt_linux
       # Remove reference to the host platform
       rm -rv "$bazelOut"/external/host_platform
     '';
