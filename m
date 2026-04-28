From: "Daniel Goertzen" <daniel.goertzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] s2n-tls: format with nixfmt-rfc-style
Date: Tue, 28 Apr 2026 15:42:05 +0000
Message-ID: <514447.patch.e377bcf5bf81@nixpkgs.nixlore.dev>
In-Reply-To: <514447@nixpkgs.nixlore.dev>
References: <514447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514447/commits/e377bcf5bf8171f7eb3c71f09a1d6d37083cba45
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses treefmt finding on the PR.

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/s2/s2n-tls/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index 70ccb78edef7..d6e52b5a172e 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -14,12 +14,15 @@
 }:
 
 let
-  cryptoLib = {
-    openssl = openssl;
-    aws-lc = aws-lc;
-    libressl = libressl;
-    boringssl = boringssl;
-  }.${cryptoBackend} or (throw "Unknown crypto backend: ${cryptoBackend}. Valid options: openssl, aws-lc, libressl, boringssl");
+  cryptoLib =
+    {
+      openssl = openssl;
+      aws-lc = aws-lc;
+      libressl = libressl;
+      boringssl = boringssl;
+    }
+    .${cryptoBackend}
+      or (throw "Unknown crypto backend: ${cryptoBackend}. Valid options: openssl, aws-lc, libressl, boringssl");
 
   # Feature notes per backend:
   # - aws-lc: PQ key exchange, FIPS support (recommended for performance/security)
