From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] seer: modernize
Date: Thu, 15 Oct 2026 22:13:29 +0000
Message-ID: <574631.patch.16c92d955173@nixpkgs.nixlore.dev>
In-Reply-To: <574631@nixpkgs.nixlore.dev>
References: <574631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574631/commits/16c92d95517350590bb4847b9c120ce0961c1343
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seer/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/se/seer/package.nix b/pkgs/by-name/se/seer/package.nix
index b8d5535aeb92..7c603185f9f9 100644
--- a/pkgs/by-name/se/seer/package.nix
+++ b/pkgs/by-name/se/seer/package.nix
@@ -7,23 +7,21 @@
   kdePackages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "seer";
   version = "2.8";
 
   src = fetchFromGitHub {
     owner = "epasveer";
     repo = "seer";
-    rev = "v${version}";
-    sha256 = "sha256-PlIA9N80EfKe7/EXYw3V3att9Qv6VHsm4mNzG2dyq/o=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PlIA9N80EfKe7/EXYw3V3att9Qv6VHsm4mNzG2dyq/o=";
   };
 
-  preConfigure = ''
-    cd src
-  '';
+  sourceRoot = "${finalAttrs.src.name}/src";
 
   patchPhase = ''
-    substituteInPlace src/{SeerGdbConfigPage,SeerMainWindow,SeerGdbWidget}.cpp \
+    substituteInPlace {SeerGdbConfigPage,SeerMainWindow,SeerGdbWidget}.cpp \
       --replace-fail "/usr/bin/gdb" "${gdb}/bin/gdb"
   '';
 
@@ -45,4 +43,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ foolnotion ];
   };
-}
+})
