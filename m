From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.altair: use finalAttrs
Date: Thu, 08 Jan 2026 04:10:44 +0000
Message-ID: <477968.patch.655f41a47d95@nixpkgs.nixlore.dev>
In-Reply-To: <477968@nixpkgs.nixlore.dev>
References: <477968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477968/commits/655f41a47d95c857ef546e81cd652754e04cde97
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/altair/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/altair/default.nix b/pkgs/development/python-modules/altair/default.nix
index 9bf7c73401b1..538ba6b9a0cb 100644
--- a/pkgs/development/python-modules/altair/default.nix
+++ b/pkgs/development/python-modules/altair/default.nix
@@ -20,7 +20,7 @@
   vega-datasets,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "altair";
   version = "5.5.0";
   pyproject = true;
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "altair-viz";
     repo = "altair";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-lrKC4FYRQEax5E0lQNhO9FLk5UOJ0TnYzqZjndlRpGI=";
   };
 
@@ -90,4 +90,4 @@ buildPythonPackage rec {
       vinetos
     ];
   };
-}
+})
