From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uriparser: 0.9.9 -> 1.0.0
Date: Sun, 28 Dec 2025 01:53:50 +0000
Message-ID: <474698.patch.fbb10abb1958@nixpkgs.nixlore.dev>
In-Reply-To: <474698@nixpkgs.nixlore.dev>
References: <474698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474698/commits/fbb10abb1958bbd2a5c0462501c7783e94e5aa24
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/uriparser/uriparser/blob/uriparser-1.0.0/ChangeLog

Fixes: CVE-2025-67899
(cherry picked from commit e9da914af2cded2c14724d79c21e32f41c83ddf9)
---
 pkgs/by-name/ur/uriparser/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ur/uriparser/package.nix b/pkgs/by-name/ur/uriparser/package.nix
index fcc368f0a788..040a551f1b5f 100644
--- a/pkgs/by-name/ur/uriparser/package.nix
+++ b/pkgs/by-name/ur/uriparser/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uriparser";
-  version = "0.9.9";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "uriparser";
     repo = "uriparser";
     tag = "uriparser-${finalAttrs.version}";
-    hash = "sha256-fICEX/Hf6Shzwt1mY0SOwaYceXWf203yjUWXq874p7E=";
+    hash = "sha256-k4hRy4kfsaxUNIITPNxzqVgl+AwiR1NpKcE9DtAbwxc=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "URIPARSER_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
+  doCheck = true;
+
   nativeCheckInputs = [ gtest ];
 
   meta = {
