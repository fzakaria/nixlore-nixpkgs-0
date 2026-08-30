From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] microsoft-edge: fix graphics libs error
Date: Sun, 30 Aug 2026 01:57:42 +0000
Message-ID: <557877.patch.87b35844a561@nixpkgs.nixlore.dev>
In-Reply-To: <557877@nixpkgs.nixlore.dev>
References: <557877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557877/commits/87b35844a5614f2fb16ac415724908be20f9b251
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d9348f9d1dfa1af59318c1c6e5fb2c7b96bca7e2)
---
 pkgs/by-name/mi/microsoft-edge/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index db72cefe74a8..b1e10843206c 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -247,9 +247,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --add-flags "--simulate-outdated-no-au='Tue, 31 Dec 2099 23:59:59 GMT'" \
       --add-flags ${lib.escapeShellArg commandLineArgs}
 
-    # Make sure that libGL and libvulkan are found by ANGLE libGLESv2.so
-    patchelf --set-rpath $rpath $out/share/microsoft/$appname/lib*GL*
-
     # Edge specific set liboneauth
     patchelf --set-rpath $rpath $out/share/microsoft/$appname/liboneauth.so
 
