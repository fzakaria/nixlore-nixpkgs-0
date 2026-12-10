From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proftpd: 1.3.9e -> 1.3.9f
Date: Thu, 10 Dec 2026 13:03:15 +0000
Message-ID: <600341.patch.e064221eaa2b@nixpkgs.nixlore.dev>
In-Reply-To: <600341@nixpkgs.nixlore.dev>
References: <600341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600341/commits/e064221eaa2b42f3a2e2f5587a5d18d7e3b776c4
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proftpd/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pr/proftpd/package.nix b/pkgs/by-name/pr/proftpd/package.nix
index f3845ec98b27..4180eb4550d1 100644
--- a/pkgs/by-name/pr/proftpd/package.nix
+++ b/pkgs/by-name/pr/proftpd/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   libcap,
   libsodium,
   openssl,
@@ -20,21 +19,17 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "proftpd";
-  version = "1.3.9e";
+  version = "1.3.9f";
 
   src = fetchFromGitHub {
     owner = "proftpd";
     repo = "proftpd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TdPdZHQt6H58s/MblgWs2Dd4r8dgL09cC3hk77nkkQM=";
+    hash = "";
   };
 
   patches = [
     ./no-install-user.patch
-    (fetchpatch {
-      url = "https://github.com/proftpd/proftpd/commit/933abc9ae115ffc59e4b2a98495ec267bf341d23.diff?full_index=1";
-      hash = "sha256-f7TFjKX1/q1YFA1q2/K4KB+LPDaFGkyf75f6vjLDkXA=";
-    })
   ];
 
   strictDeps = true;
