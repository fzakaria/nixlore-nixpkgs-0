From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildstream-plugins: Use `finalAttrs` pattern
Date: Tue, 14 Apr 2026 19:48:44 +0000
Message-ID: <510073.patch.06feda856c19@nixpkgs.nixlore.dev>
In-Reply-To: <510073@nixpkgs.nixlore.dev>
References: <510073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510073/commits/06feda856c1955df8d0c2845d584ccb03e570d4e
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes the `meta.changelog` attribute, which pointed at a
nonexistent release-tag page; use the NEWS file at the tag instead.
---
 .../python-modules/buildstream-plugins/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/buildstream-plugins/default.nix b/pkgs/development/python-modules/buildstream-plugins/default.nix
index fe5e7297ce7c..b4255def998a 100644
--- a/pkgs/development/python-modules/buildstream-plugins/default.nix
+++ b/pkgs/development/python-modules/buildstream-plugins/default.nix
@@ -7,7 +7,7 @@
   cython,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "buildstream-plugins";
   version = "2.8.0";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "apache";
     repo = "buildstream-plugins";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-9FlSgGOSXhSAyVwVIRzd+rc1PytxKmrss36dxaswKvs=";
   };
 
@@ -35,11 +35,11 @@ buildPythonPackage rec {
   };
 
   meta = {
-    changelog = "https://github.com/apache/buildstream-plugins/releases/tag/${version}";
+    changelog = "https://github.com/apache/buildstream-plugins/blob/${finalAttrs.src.tag}/NEWS";
     description = "BuildStream plugins";
     homepage = "https://github.com/apache/buildstream-plugins";
     platforms = lib.platforms.linux;
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ shymega ];
   };
-}
+})
