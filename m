From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fex: fix build with CMake 4.5
Date: Sat, 28 Nov 2026 11:13:52 +0000
Message-ID: <594538.patch.aad9cdc863f5@nixpkgs.nixlore.dev>
In-Reply-To: <594538@nixpkgs.nixlore.dev>
References: <594538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594538/commits/aad9cdc863f5da72c59f5da96b1e2fa8cd5cf779
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 5b862472077d6c7229a29bafb2af2996d73693fe)
---
 pkgs/by-name/fe/fex/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index a7ccbd9850db..68380b71b12e 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -2,6 +2,7 @@
   lib,
   llvmPackages,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   ninja,
   pkg-config,
@@ -131,6 +132,14 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  patches = [
+    # CMake 4.5 rejects the DEPENDS argument to install(CODE)
+    (fetchpatch {
+      url = "https://github.com/FEX-Emu/FEX/commit/e1ae133ddd31959b9050b619714950996f21c4ac.patch";
+      hash = "sha256-CCjLsfyTeY9ZnCMnGbdQxY77JXOgXLgEJDizqscANIk=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace FEXCore/include/git_version.h.in \
       --replace-fail "@GIT_HASH_ARRAY@" "" \
