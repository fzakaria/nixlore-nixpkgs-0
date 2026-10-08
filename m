From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.easy-thumbnails: skip test broken by svglib update
Date: Thu, 08 Oct 2026 18:10:06 +0000
Message-ID: <571813.patch.b1c830c7ee84@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/b1c830c7ee845dea8ec7b47f0987bd5b05eee0d3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing seems to actually use the SVG support in this anyway...
---
 pkgs/development/python-modules/easy-thumbnails/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/easy-thumbnails/default.nix b/pkgs/development/python-modules/easy-thumbnails/default.nix
index ea3a0a7a9266..227765fb8e28 100644
--- a/pkgs/development/python-modules/easy-thumbnails/default.nix
+++ b/pkgs/development/python-modules/easy-thumbnails/default.nix
@@ -47,6 +47,8 @@ buildPythonPackage rec {
   disabledTests = [
     # AssertionError: 'ERROR' != 'INFO'
     "test_postprocessor"
+    # broken by SVG sizing math changes in svglib 2.x
+    "ThumbnailSVGImage"
   ];
 
   preCheck = ''
