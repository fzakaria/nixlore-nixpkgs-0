From: "Alexander Sergeev" <etc9053@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] drogon: 1.9.12 -> 1.9.14
Date: Mon, 16 Nov 2026 08:24:42 +0000
Message-ID: <588927.patch.a4837bc49e55@nixpkgs.nixlore.dev>
In-Reply-To: <588927@nixpkgs.nixlore.dev>
References: <588927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588927/commits/a4837bc49e5547a7334602533de9670041c045d2
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade drogon and refresh the source hash. Add curl to the build inputs because the 1.9.14 install check uses it for integration-server readiness checks.

https://github.com/drogonframework/drogon/releases/tag/v1.9.14

Assisted-by: GitHub Copilot (gpt-6-luna)

Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 pkgs/by-name/dr/drogon/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drogon/package.nix b/pkgs/by-name/dr/drogon/package.nix
index 398eb55a86c7..a3c264584506 100644
--- a/pkgs/by-name/dr/drogon/package.nix
+++ b/pkgs/by-name/dr/drogon/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  curl,
   jsoncpp,
   libossp_uuid,
   zlib,
@@ -24,17 +25,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "drogon";
-  version = "1.9.12";
+  version = "1.9.14";
 
   src = fetchFromGitHub {
     owner = "drogonframework";
     repo = "drogon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Rx6PpouEXW1J44oK+wCnnGQa0i+H5KSboLLATLMCBBg=";
+    hash = "sha256-hH6uewql77lh8f3807bxKHbl1xGSZvpeoDcGib/ImYI=";
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    curl
+  ];
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doInstallCheck)
@@ -77,6 +81,9 @@ stdenv.mkDerivation (finalAttrs: {
   # in the buildPhase)
   doInstallCheck = stdenv.buildPlatform == stdenv.hostPlatform;
 
+  # The integration tests start a local HTTP server.
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     homepage = "https://github.com/drogonframework/drogon";
     description = "C++14/17 based HTTP web application framework";
