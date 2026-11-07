From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] aws-c-common: 0.12.4 -> 1.0.0
Date: Sat, 07 Nov 2026 14:46:30 +0000
Message-ID: <584522.patch.7e9b45be193c@nixpkgs.nixlore.dev>
In-Reply-To: <584522@nixpkgs.nixlore.dev>
References: <584522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584522/commits/7e9b45be193c1b5fa2537b4b2900ffb1ebc6815e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 68edea920bd99c5f0c6687db9d0458ca4fab3bc9)
---
 pkgs/by-name/aw/aws-c-common/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-c-common/package.nix b/pkgs/by-name/aw/aws-c-common/package.nix
index 46dd7b013a25..d0d61fd14667 100644
--- a/pkgs/by-name/aw/aws-c-common/package.nix
+++ b/pkgs/by-name/aw/aws-c-common/package.nix
@@ -9,13 +9,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-c-common";
   # nixpkgs-update: no auto update
-  version = "0.12.4";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-common";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-hKCIPZlLPyH7D3Derk2onyqTzWGUtCx+f2+EKtAKlwA=";
+    hash = "sha256-m3CZwGUDnI+DIrxMPGpjVszZ0UI2aSQ18afbscafW6o=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
         "promise_test_multiple_waiters"
         # Flaky test https://github.com/NixOS/nixpkgs/issues/443233
         "test_memory_usage_maxrss"
+        # Broken upstream test https://github.com/NixOS/nixpkgs/pull/565568#issuecomment-5802423215
+        "test_file_path_read_from_offset_direct_io"
       ];
     in
     ''
