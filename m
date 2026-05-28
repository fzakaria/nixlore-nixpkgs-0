From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] or-tools: fix darwin install_name
Date: Thu, 28 May 2026 10:14:50 +0000
Message-ID: <525159.patch.8d4a938401fa@nixpkgs.nixlore.dev>
In-Reply-To: <525159@nixpkgs.nixlore.dev>
References: <525159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525159/commits/8d4a938401fad6904057b0cc9216920342f1f8f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca06979777e83eafe49af098ead51006b0698b9e)
---
 pkgs/by-name/or/or-tools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
index 90754354a478..eb312fbff8cc 100644
--- a/pkgs/by-name/or/or-tools/package.nix
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -137,6 +137,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (lib.cmakeBool "CMAKE_MACOSX_RPATH" false)
+    (lib.cmakeFeature "CMAKE_INSTALL_NAME_DIR" "${placeholder "out"}/lib")
+    (lib.cmakeBool "CMAKE_BUILD_WITH_INSTALL_NAME_DIR" true)
   ];
 
   strictDeps = true;
