From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg-normalize: 1.37.3 -> 1.37.6
Date: Sat, 02 May 2026 14:20:41 +0000
Message-ID: <515884.patch.25abaa96e43a@nixpkgs.nixlore.dev>
In-Reply-To: <515884@nixpkgs.nixlore.dev>
References: <515884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515884/commits/25abaa96e43a01ace15e86954db5a86a4e726aa5
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/slhck/ffmpeg-normalize/compare/v1.37.3...v1.37.6
Changelogs:
> https://github.com/slhck/ffmpeg-normalize/releases/tag/v1.37.6
> https://github.com/slhck/ffmpeg-normalize/releases/tag/v1.37.5
> https://github.com/slhck/ffmpeg-normalize/releases/tag/v1.37.4
---
 pkgs/by-name/ff/ffmpeg-normalize/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ff/ffmpeg-normalize/package.nix b/pkgs/by-name/ff/ffmpeg-normalize/package.nix
index 503bf797b9dc..ef76e3111299 100644
--- a/pkgs/by-name/ff/ffmpeg-normalize/package.nix
+++ b/pkgs/by-name/ff/ffmpeg-normalize/package.nix
@@ -7,13 +7,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "ffmpeg-normalize";
-  version = "1.37.3";
+  version = "1.37.6";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "ffmpeg_normalize";
-    hash = "sha256-mN4vmiST+LV5Bv/QZ9Pvo3qzhTaeD3MpDa8sLNqjeW0=";
+    hash = "sha256-zsfWqdGyEI8OT4/L0wTxkmdqcI6NEfr5SAc7+O7FYu4=";
   };
 
   build-system = with python3Packages; [ uv-build ];
@@ -29,9 +29,6 @@ python3Packages.buildPythonApplication rec {
 
   postPatch = with python3Packages; ''
     substituteInPlace pyproject.toml \
-      --replace-fail \
-      'requires = ["uv_build>=0.8.14,<0.9.0"]' \
-      'requires = ["uv_build==${uv-build.version}"]' \
       --replace-fail \
       'colorlog==6.7.0' \
       'colorlog==${colorlog.version}'
