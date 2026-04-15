From: "sspans-sbp" <84081351+sspans-sbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] unbreak semantic-release on aarch64 by adding setuptools
Date: Wed, 15 Apr 2026 10:51:35 +0000
Message-ID: <510260.patch.1088a21feeb0@nixpkgs.nixlore.dev>
In-Reply-To: <510260@nixpkgs.nixlore.dev>
References: <510260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510260/commits/1088a21feeb05d7768231ea489731a04fe03c941
X-GitHub-Login: sspans-sbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/semantic-release/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/semantic-release/package.nix b/pkgs/by-name/se/semantic-release/package.nix
index 16d07edb37e3..030743546f27 100644
--- a/pkgs/by-name/se/semantic-release/package.nix
+++ b/pkgs/by-name/se/semantic-release/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   lib,
   python3,
+  setuptools,
   stdenv,
 }:
 
@@ -40,7 +41,5 @@ buildNpmPackage rec {
     homepage = "https://semantic-release.gitbook.io/semantic-release/";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.sestrella ];
-    # https://hydra.nixos.org/job/nixpkgs/trunk/semantic-release.aarch64-linux
-    badPlatforms = [ "aarch64-linux" ];
   };
 }
