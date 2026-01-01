From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skia-aseprite: fix build
Date: Thu, 01 Jan 2026 17:09:48 +0000
Message-ID: <475963.patch.49171c12a157@nixpkgs.nixlore.dev>
In-Reply-To: <475963@nixpkgs.nixlore.dev>
References: <475963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475963/commits/49171c12a15730fd32a40976daa38619de9dd844
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skia-aseprite/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sk/skia-aseprite/package.nix b/pkgs/by-name/sk/skia-aseprite/package.nix
index e901343a2941..cb56f0a9475b 100644
--- a/pkgs/by-name/sk/skia-aseprite/package.nix
+++ b/pkgs/by-name/sk/skia-aseprite/package.nix
@@ -42,8 +42,6 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   # Using substituteInPlace because no clean upstream backport for GCC 15 exists for this version of Skia, newer versions fix this with large refactorings.
   postPatch = ''
-    substituteInPlace include/private/SkSLProgramKind.h \
-      --replace-fail "#include <cinttypes>" "#include <cinttypes>
     #include <cstdint>"
     substituteInPlace src/sksl/transform/SkSLTransform.h \
       --replace-fail "#include <vector>" "#include <vector>
