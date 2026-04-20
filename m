From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/31] rounded-mgenplus: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:26 +0000
Message-ID: <511832.patch.0c486bde84a0@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/0c486bde84a0bc6c80e18472c0079bf74235704a
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rounded-mgenplus/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rounded-mgenplus/package.nix b/pkgs/by-name/ro/rounded-mgenplus/package.nix
index 0d3d6f55119f..506b54440d67 100644
--- a/pkgs/by-name/ro/rounded-mgenplus/package.nix
+++ b/pkgs/by-name/ro/rounded-mgenplus/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  p7zip,
+  _7zz,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -14,9 +14,13 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-7OpnZJc9k5NiOPHAbtJGMQvsMg9j81DCvbfo0f7uJcw=";
   };
 
+  # avoid automatic move to extracted subdir because the 7z archive has files
+  # and dirs at the root
   sourceRoot = ".";
 
-  nativeBuildInputs = [ p7zip ];
+  nativeBuildInputs = [
+    _7zz
+  ];
 
   installPhase = ''
     runHook preInstall
