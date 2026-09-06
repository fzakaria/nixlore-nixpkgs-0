From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prevail: 0.2.0 -> 0.2.6
Date: Sun, 06 Sep 2026 07:06:14 +0000
Message-ID: <560447.patch.30cee4f875a5@nixpkgs.nixlore.dev>
In-Reply-To: <560447@nixpkgs.nixlore.dev>
References: <560447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560447/commits/30cee4f875a5388ec4db10aa9f456570afd3d77f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07a9b5ebc4e02a37da018115634f37c5577b92c4)
---
 pkgs/by-name/pr/prevail/package.nix                     | 4 ++--
 pkgs/by-name/pr/prevail/remove-fetchcontent-usage.patch | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prevail/package.nix b/pkgs/by-name/pr/prevail/package.nix
index dc0228506381..ad82e878dd69 100644
--- a/pkgs/by-name/pr/prevail/package.nix
+++ b/pkgs/by-name/pr/prevail/package.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "prevail";
-  version = "0.2.0";
+  version = "0.2.6";
 
   src = fetchFromGitHub {
     owner = "vbpf";
     repo = "prevail";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-qlQSoz9GE2Z2rzmrPIj+HnIQmNxiBSgvR40FR9psuDc=";
+    hash = "sha256-c4km7WO9K0Hb0mTOkilXLwpFC8pJ8MEIqqlpBLJoC10=";
   };
 
   patches = [
diff --git a/pkgs/by-name/pr/prevail/remove-fetchcontent-usage.patch b/pkgs/by-name/pr/prevail/remove-fetchcontent-usage.patch
index 84827c87db01..6658e260df63 100644
--- a/pkgs/by-name/pr/prevail/remove-fetchcontent-usage.patch
+++ b/pkgs/by-name/pr/prevail/remove-fetchcontent-usage.patch
@@ -6,7 +6,7 @@ diff --git a/CMakeLists.txt b/CMakeLists.txt
  
  FetchContent_Declare(GSL
 -  GIT_REPOSITORY "https://github.com/microsoft/GSL"
--  GIT_TAG "v4.2.0"
+-  GIT_TAG "v4.2.2"
 -  GIT_SHALLOW ON
 +  SOURCE_DIR "@gslSrc@"
  )
@@ -17,7 +17,7 @@ diff --git a/CMakeLists.txt b/CMakeLists.txt
  if (prevail_ENABLE_TESTS)
    FetchContent_Declare(Catch2
 -    GIT_REPOSITORY "https://github.com/catchorg/Catch2.git"
--    GIT_TAG "v3.13.0"
+-    GIT_TAG "v3.15.3"
 -    GIT_SHALLOW ON
 +    SOURCE_DIR "@catch2Src@"
    )
