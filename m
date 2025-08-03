From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toml11: 3.7.1 -> 4.4.0
Date: Sun, 03 Aug 2025 11:30:38 +0000
Message-ID: <430607.patch.6d99a663d5b5@nixpkgs.nixlore.dev>
In-Reply-To: <430607@nixpkgs.nixlore.dev>
References: <430607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430607/commits/6d99a663d5b557fb97f3d7727a9d29a03c4b48bd
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Major bump, see https://github.com/ToruNiina/toml11/releases/tag/v4.4.0
for the current release notes

The cmake flags were taken from the project readme,
https://github.com/ToruNiina/toml11#precompile-library
---
 pkgs/by-name/to/toml11/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/toml11/package.nix b/pkgs/by-name/to/toml11/package.nix
index da90f7ab1265..347b37f13b2e 100644
--- a/pkgs/by-name/to/toml11/package.nix
+++ b/pkgs/by-name/to/toml11/package.nix
@@ -7,18 +7,22 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "toml11";
-  version = "3.7.1";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "ToruNiina";
     repo = "toml11";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-HnhXBvIjo1JXhp+hUQvjs83t5IBVbNN6o3ZGhB4WESQ=";
+    hash = "sha256-sgWKYxNT22nw376ttGsTdg0AMzOwp8QH3E8mx0BZJTQ=";
   };
 
   nativeBuildInputs = [
     cmake
   ];
+  cmakeFlags = [
+    "TOML11_PRECOMPILE=ON"
+    "CMAKE_CXX_STANDARD=11/14/17/20"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/ToruNiina/toml11";
@@ -41,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
         and Windows.
     '';
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = [ ];
     platforms = platforms.unix ++ platforms.windows;
   };
 })
