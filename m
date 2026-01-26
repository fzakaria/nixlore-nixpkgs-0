From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] {recoll,psi-plus}: move wrapQtAppsHook in the list of nativeBuildInputs
Date: Mon, 26 Jan 2026 04:45:25 +0000
Message-ID: <483875.patch.6c99841ac165@nixpkgs.nixlore.dev>
In-Reply-To: <483875@nixpkgs.nixlore.dev>
References: <483875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483875/commits/6c99841ac165f59e8df1a503387ef2e70c0f2b2f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this cleans up the derivation at the cost of a rebuild
---
 .../networking/instant-messengers/psi-plus/default.nix        | 4 ++--
 pkgs/applications/search/recoll/default.nix                   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
index 03670bebed13..184c69feb4e0 100644
--- a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
+++ b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
@@ -64,11 +64,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     qttools
+    wrapQtAppsHook
   ]
   ++ lib.optionals enablePsiMedia [
     pkg-config
-  ]
-  ++ [ wrapQtAppsHook ];
+  ];
 
   buildInputs = [
     qtbase
diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
index 850ad120df28..382c681634c0 100644
--- a/pkgs/applications/search/recoll/default.nix
+++ b/pkgs/applications/search/recoll/default.nix
@@ -120,6 +120,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     which
+    wrapQtAppsHook
   ]
   ++ lib.optionals withGui [
     qtbase
@@ -127,8 +128,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals withPython [
     python3Packages.setuptools
-  ]
-  ++ [ wrapQtAppsHook ];
+  ];
 
   buildInputs = [
     aspell
