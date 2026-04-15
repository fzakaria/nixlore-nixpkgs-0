From: "sspans-sbp" <84081351+sspans-sbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update package.nix
Date: Wed, 15 Apr 2026 10:51:38 +0000
Message-ID: <510260.patch.9b5cc431d4e2@nixpkgs.nixlore.dev>
In-Reply-To: <510260@nixpkgs.nixlore.dev>
References: <510260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510260/commits/9b5cc431d4e28431b27daf7ff3d9ba138c6b68bb
X-GitHub-Login: sspans-sbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/semantic-release/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/se/semantic-release/package.nix b/pkgs/by-name/se/semantic-release/package.nix
index 056d3af467c5..7678985ecc58 100644
--- a/pkgs/by-name/se/semantic-release/package.nix
+++ b/pkgs/by-name/se/semantic-release/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   lib,
   python3,
-  setuptools,
   stdenv,
 }:
 
@@ -23,12 +22,13 @@ buildNpmPackage rec {
 
   dontNpmBuild = true;
 
-  nativeBuildInputs = [
-    python3
-    setuptools
-  ]
+  nativeBuildInputs = [ python3 ]
   ++ lib.optional stdenv.hostPlatform.isDarwin cctools;
 
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
+
   # Fixes `semantic-release --version` output
   postPatch = ''
     substituteInPlace package.json --replace \
