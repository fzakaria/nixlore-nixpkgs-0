From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.steamworkspy: 26780de81b8c14d48fe8d757c642086f2af2a66b -> 1.6.5-unstable-2026-06-18, fix version format
Date: Fri, 05 Jun 2026 10:12:37 +0000
Message-ID: <528328.patch.24be79a0bb2b@nixpkgs.nixlore.dev>
In-Reply-To: <528328@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328/commits/24be79a0bb2b163b5a4cde29269fb8d0303f173f
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/steamworkspy/default.nix           | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/steamworkspy/default.nix b/pkgs/development/python-modules/steamworkspy/default.nix
index 30febf39f743..3a200e50fd0d 100644
--- a/pkgs/development/python-modules/steamworkspy/default.nix
+++ b/pkgs/development/python-modules/steamworkspy/default.nix
@@ -8,14 +8,11 @@
   setuptools,
 }:
 let
-  rev = "26780de81b8c14d48fe8d757c642086f2af2a66b";
-
   src = fetchFromGitHub {
     owner = "philippj";
     repo = "SteamworksPy";
-    inherit rev;
-    hash = "sha256-nSGkEP6tny/Kv2+YjldFCYrLe1jnKOTa+w1/KCpSLsU=";
-
+    rev = "c021d1c186084d22a21817fc4fe5fad1e1c20a7e";
+    hash = "sha256-pAl/utInHYZsqCjvVHTeQU4jOX/Vim9EEO6jIFhwz9w=";
   };
   steamworksSrc = fetchzip {
     url = "https://web.archive.org/web/20250527013243/https://partner.steamgames.com/downloads/steamworks_sdk_162.zip";
@@ -24,7 +21,7 @@ let
 
   library = stdenv.mkDerivation {
     pname = "steamworkspy-c";
-    version = rev;
+    version = "1.6.5-unstable-2026-06-18";
 
     unpackPhase = ''
       runHook preUnpack
@@ -48,7 +45,7 @@ in
 
 buildPythonPackage {
   pname = "steamworkspy";
-  version = rev;
+  version = "1.6.5-unstable-2026-06-18";
   pyproject = true;
 
   inherit src;
