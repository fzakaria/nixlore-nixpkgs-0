From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fex: fix build with CMake 4.5
Date: Tue, 24 Nov 2026 07:15:41 +0000
Message-ID: <592455.patch.5b862472077d@nixpkgs.nixlore.dev>
In-Reply-To: <592455@nixpkgs.nixlore.dev>
References: <592455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592455/commits/5b862472077d6c7229a29bafb2af2996d73693fe
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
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
