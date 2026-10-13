From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kagen: modernize
Date: Tue, 13 Oct 2026 20:37:24 +0000
Message-ID: <573761.patch.b1757f5b3fea@nixpkgs.nixlore.dev>
In-Reply-To: <573761@nixpkgs.nixlore.dev>
References: <573761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573761/commits/b1757f5b3fea6049cfc2dc7c648b8e3766b04a6a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ka/kagen/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ka/kagen/package.nix b/pkgs/by-name/ka/kagen/package.nix
index cafacbff8ac7..ba4a75d8b779 100644
--- a/pkgs/by-name/ka/kagen/package.nix
+++ b/pkgs/by-name/ka/kagen/package.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "kagen";
   version = "1.2.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "KarlsruheGraphGeneration";
     repo = "kagen";
@@ -30,11 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    mpi
     pkg-config
   ];
 
   buildInputs = [
     imagemagick
+    gtest
   ];
 
   propagatedBuildInputs = [
