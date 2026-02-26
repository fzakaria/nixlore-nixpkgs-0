From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stuntrally: fix build with boost 1.89
Date: Thu, 26 Feb 2026 07:33:24 +0000
Message-ID: <494266.patch.72bc7bff1c16@nixpkgs.nixlore.dev>
In-Reply-To: <494266@nixpkgs.nixlore.dev>
References: <494266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494266/commits/72bc7bff1c16bc01ead0386d71ac86986fbf1947
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stuntrally/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/st/stuntrally/package.nix b/pkgs/by-name/st/stuntrally/package.nix
index d24d33ed54f2..f95558204b65 100644
--- a/pkgs/by-name/st/stuntrally/package.nix
+++ b/pkgs/by-name/st/stuntrally/package.nix
@@ -51,6 +51,11 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/vdrift/paths.cpp \
       --replace-fail "@GAME_DATA_DIR@" "$out/share/stuntrally3/data" \
       --replace-fail "@GAME_CONFIG_DIR@" "$out/share/stuntrally3/config"
+
+    # Fix build with boost 1.89
+    substituteInPlace CMake/AddMissingTargets.cmake --replace-fail \
+      'find_package(Boost REQUIRED COMPONENTS system thread filesystem)' \
+      'find_package(Boost REQUIRED COMPONENTS thread filesystem)'
   '';
 
   strictDeps = true;
