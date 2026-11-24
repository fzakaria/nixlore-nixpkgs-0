From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] aws-c-sdkutils: enable strictDeps, enable structuredAttrs, modernize
Date: Tue, 24 Nov 2026 15:07:56 +0000
Message-ID: <592614.patch.43f7d9de8789@nixpkgs.nixlore.dev>
In-Reply-To: <592614@nixpkgs.nixlore.dev>
References: <592614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592614/commits/43f7d9de8789ffc0353d7827cf0274a490543b09
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-c-sdkutils/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/aws-c-sdkutils/package.nix b/pkgs/by-name/aw/aws-c-sdkutils/package.nix
index 448905f49d2e..e6dcc833ea0b 100644
--- a/pkgs/by-name/aw/aws-c-sdkutils/package.nix
+++ b/pkgs/by-name/aw/aws-c-sdkutils/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-sdkutils";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-SxEt4W5Bxdo+gJiP09FRKzGrqW/wO4NufRgBbWDph/g=";
   };
 
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     aws-c-common
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
   ];
@@ -37,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit nix;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "AWS SDK utility library";
     homepage = "https://github.com/awslabs/aws-c-sdkutils";
