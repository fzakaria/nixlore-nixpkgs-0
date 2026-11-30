From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faust2: 2.88.0 -> 2.95.5
Date: Mon, 30 Nov 2026 20:35:58 +0000
Message-ID: <595784.patch.11441d25a38a@nixpkgs.nixlore.dev>
In-Reply-To: <595784@nixpkgs.nixlore.dev>
References: <595784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595784/commits/11441d25a38a7a44f5fb5cdbb8e7e7361474c49d
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (claude.ai) model Claude Sonnet 5.5
---
 pkgs/by-name/fa/faust2/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faust2/package.nix b/pkgs/by-name/fa/faust2/package.nix
index f8d90bc272da..1276a8a69fc2 100644
--- a/pkgs/by-name/fa/faust2/package.nix
+++ b/pkgs/by-name/fa/faust2/package.nix
@@ -23,13 +23,13 @@
 
 let
 
-  version = "2.88.0";
+  version = "2.95.5";
 
   src = fetchFromGitHub {
     owner = "grame-cncm";
     repo = "faust";
     tag = version;
-    hash = "sha256-S6P0WqxnCvMp7DsbAnGkBZg/wOedu4b9TggcGA2iQdw=";
+    hash = "sha256-dkKg/Au8C6vLCucwkPQlEYnLY46x4+di5UeGFDVUSoY=";
     fetchSubmodules = true;
   };
 
@@ -127,6 +127,9 @@ let
       cmakeFlags = [
         "-C../backends/all.cmake"
         "-C../targets/all.cmake"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        (lib.cmakeBool "INCLUDE_LLVM_STATIC_IN_ARCHIVE" false)
       ];
 
       postInstall = ''
