From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] ode: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:12:47 +0000
Message-ID: <598343.patch.1b2d699e0f1b@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/1b2d699e0f1b67785c1368bddcf6ce1a785ef2ed
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/ode/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/od/ode/package.nix b/pkgs/by-name/od/ode/package.nix
index f6776c64fd7f..661423257068 100644
--- a/pkgs/by-name/od/ode/package.nix
+++ b/pkgs/by-name/od/ode/package.nix
@@ -13,11 +13,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-yRooxv8mUChHhKeccmo4DWr+yH7PejXDKmvgxbdFE+g=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   env.CXXFLAGS = lib.optionalString stdenv.cc.isClang (toString [
     "-std=c++14"
     "-Wno-error=c++11-narrowing"
   ]);
 
+  # ode-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/bin/ode-config
+  '';
+
   meta = {
     description = "Open Dynamics Engine";
     mainProgram = "ode-config";
