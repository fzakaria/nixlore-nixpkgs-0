From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] mozcdic-ut-edict2: 0-unstable-2024-10-12 -> 0-unstable-2026-07-08
Date: Tue, 06 Oct 2026 05:08:49 +0000
Message-ID: <570751.patch.ca724ed234e8@nixpkgs.nixlore.dev>
In-Reply-To: <570751@nixpkgs.nixlore.dev>
References: <570751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570751/commits/ca724ed234e83d9abcfdfe66f65177142f61b3bd
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adapt installation to the upstream .txt.bz2 format and remove the empty hydraPlatforms exclusion.
---
 pkgs/by-name/mo/mozcdic-ut-edict2/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-edict2/package.nix b/pkgs/by-name/mo/mozcdic-ut-edict2/package.nix
index 6d0335dcf1b5..d63a8ba32dd2 100644
--- a/pkgs/by-name/mo/mozcdic-ut-edict2/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-edict2/package.nix
@@ -7,19 +7,19 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-edict2";
-  version = "0-unstable-2024-10-12";
+  version = "0-unstable-2026-07-08";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-edict2";
-    rev = "f68299b7113080d5e1981c97db490b3075874445";
-    hash = "sha256-PdHGVudApWgQaxvAsdVui1XQR+4JHjGkhGHfcwL3wjc=";
+    rev = "8fe8f7918baf513c3d7e243807dfcda2d5c30139";
+    hash = "sha256-YCxAmNmHVfGS1VxExK5FWQOA/SXBNuamU9yIWmfN9VU=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    install -Dt $out mozcdic-ut-edict2.txt.tar.bz2
+    install -Dt $out mozcdic-ut-edict2.txt.bz2
 
     runHook postInstall
   '';
@@ -40,8 +40,5 @@ stdenvNoCC.mkDerivation {
     ];
     maintainers = with lib.maintainers; [ pineapplehunter ];
     platforms = lib.platforms.all;
-    # this does not need to be separately built
-    # it only provides some zip files
-    hydraPlatforms = [ ];
   };
 }
