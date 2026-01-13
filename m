From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] flood-for-transmission: use finalAttrs pattern
Date: Tue, 13 Jan 2026 04:27:11 +0000
Message-ID: <479566.patch.d116c9128569@nixpkgs.nixlore.dev>
In-Reply-To: <479566@nixpkgs.nixlore.dev>
References: <479566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479566/commits/d116c9128569a538a78bf254e409fbfeae6f062d
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flood-for-transmission/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
index 29afbc3c1070..0f9001f2cc45 100644
--- a/pkgs/by-name/fl/flood-for-transmission/package.nix
+++ b/pkgs/by-name/fl/flood-for-transmission/package.nix
@@ -5,14 +5,14 @@
   fetchFromGitHub,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "flood-for-transmission";
   version = "2025-07-19T10-51-22";
 
   src = fetchFromGitHub {
     owner = "johman10";
     repo = "flood-for-transmission";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-2oHEVvZZcxH9RBKreaiwFKp7Iu5ijYdpXdgVknCxwKw=";
   };
 
@@ -36,4 +36,4 @@ buildNpmPackage rec {
     maintainers = with lib.maintainers; [ al3xtjames ];
     platforms = lib.platforms.all;
   };
-}
+})
