From: "solarfire" <xatra169@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] kate-discord-rpc: move everything but cmake to buildInputs fixes the "missing dependency" error when building
Date: Wed, 29 Jul 2026 12:57:08 +0000
Message-ID: <547082.patch.c58f085ab30e@nixpkgs.nixlore.dev>
In-Reply-To: <547082@nixpkgs.nixlore.dev>
References: <547082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547082/commits/c58f085ab30e19fa8df73d14e6fb5c07419d70c1
X-GitHub-Login: Xatra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kate-discord-rpc/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kate-discord-rpc/package.nix b/pkgs/by-name/ka/kate-discord-rpc/package.nix
index 27b2fd8c46d7..879e95196844 100644
--- a/pkgs/by-name/ka/kate-discord-rpc/package.nix
+++ b/pkgs/by-name/ka/kate-discord-rpc/package.nix
@@ -25,8 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
   strictDeps = true;
 
-  nativeBuildInputs = [
-    cmake
+  buildInputs = [
     kdePackages.extra-cmake-modules
     kdePackages.kcoreaddons
     kdePackages.kconfig
@@ -37,6 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
     rapidjson
   ];
 
+  nativeBuildInputs = [
+    cmake
+  ];
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
