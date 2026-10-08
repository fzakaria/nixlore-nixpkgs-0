From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.dbt-common: use finalAttrs
Date: Thu, 08 Oct 2026 04:29:36 +0000
Message-ID: <571607.patch.9e2f7e3a10e3@nixpkgs.nixlore.dev>
In-Reply-To: <571607@nixpkgs.nixlore.dev>
References: <571607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571607/commits/9e2f7e3a10e3656eebeb1d1e4959bd18c7008db7
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-common/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index a5183be7777a..ee5173f8953f 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -28,7 +28,7 @@
   pytest-xdist,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dbt-common";
   version = "1.37.3-unstable-2026-03-27";
   pyproject = true;
@@ -86,7 +86,7 @@ buildPythonPackage rec {
     #!nix-shell -i bash -p git common-updater-scripts perl
 
     tmpdir="$(mktemp -d)"
-    git clone --depth=1 "${src.gitRepoUrl}" "$tmpdir"
+    git clone --depth=1 "${finalAttrs.src.gitRepoUrl}" "$tmpdir"
 
     pushd "$tmpdir"
 
@@ -109,4 +109,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
