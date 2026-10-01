From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mimic: Fix build by ignoring warning
Date: Thu, 01 Oct 2026 07:22:25 +0000
Message-ID: <568915.patch.92fbd1cf3f45@nixpkgs.nixlore.dev>
In-Reply-To: <568915@nixpkgs.nixlore.dev>
References: <568915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568915/commits/92fbd1cf3f45e64f7649c14d0c32a6434f2422b3
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the build fails due an initialized but unused local variable.
---
 pkgs/by-name/mi/mimic/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mi/mimic/package.nix b/pkgs/by-name/mi/mimic/package.nix
index 5b158b89ee77..943961ba334f 100644
--- a/pkgs/by-name/mi/mimic/package.nix
+++ b/pkgs/by-name/mi/mimic/package.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-Wno-error=free-nonheap-object"
     # Fix build w/ glibc-2.44
     "-Wno-error=discarded-qualifiers"
+    # Needed with GCC 16
+    "-Wno-error=unused-but-set-variable"
   ];
 
   postInstall = ''
