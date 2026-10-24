From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] archivy: fix wtforms eval by using fetchFromGitHub
Date: Sat, 24 Oct 2026 18:33:51 +0000
Message-ID: <578423.patch.0702c96052d9@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423/commits/0702c96052d9dc4393aa70c55ae5b00c70811cec
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archivy/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/archivy/package.nix b/pkgs/by-name/ar/archivy/package.nix
index dd0102e4c1a0..38d17359c87d 100644
--- a/pkgs/by-name/ar/archivy/package.nix
+++ b/pkgs/by-name/ar/archivy/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchPypi,
+  fetchFromGitHub,
 }:
 
 let
@@ -11,10 +12,11 @@ let
       wtforms = super.wtforms.overridePythonAttrs (oldAttrs: rec {
         version = "2.3.1";
 
-        src = fetchPypi {
-          pname = "WTForms";
-          inherit version;
-          sha256 = "sha256-hhoTs65SHWcA2sOydxlwvTVKY7pwQ+zDqCtSiFlqGXI=";
+        src = fetchFromGitHub {
+          owner = "wtforms";
+          repo = "wtforms";
+          tag = version;
+          hash = "sha256-NEhC4Zc1WZujO16UtfDwtNWw6Acec/xAVEeB5gu8hQM=";
         };
 
         doCheck = false;
