From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] aws-checksums: enable strictDeps, enable structuredAttrs, modernize
Date: Tue, 24 Nov 2026 15:07:57 +0000
Message-ID: <592614.patch.4bee5388172d@nixpkgs.nixlore.dev>
In-Reply-To: <592614@nixpkgs.nixlore.dev>
References: <592614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592614/commits/4bee5388172d9a29159ef4c1f5b5803a890bafd5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-checksums/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-checksums/package.nix b/pkgs/by-name/aw/aws-checksums/package.nix
index f84caea55c11..0e00b304ae7e 100644
--- a/pkgs/by-name/aw/aws-checksums/package.nix
+++ b/pkgs/by-name/aw/aws-checksums/package.nix
@@ -15,14 +15,16 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-checksums";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Yvv4NT90715zMBqBeJz7o2WTDRSjszPpBsFGMVTMc4I=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Yvv4NT90715zMBqBeJz7o2WTDRSjszPpBsFGMVTMc4I=";
   };
 
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [ aws-c-common ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
   ];
@@ -31,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit nix;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "HW accelerated CRC32c and CRC32";
     homepage = "https://github.com/awslabs/aws-checksums";
