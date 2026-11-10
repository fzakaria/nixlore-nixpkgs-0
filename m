From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proftpd: patch regression with OpenSSH keys
Date: Tue, 10 Nov 2026 20:45:21 +0000
Message-ID: <586383.patch.eea2181f5fa5@nixpkgs.nixlore.dev>
In-Reply-To: <586383@nixpkgs.nixlore.dev>
References: <586383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586383/commits/eea2181f5fa560b9013fa4d13aa7e9e1fd89cd19
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/proftpd/proftpd/issues/2411

These fixes will be included in 1.3.9f, but that has not been released
yet.

(cherry picked from commit 190c32f07a0c947d9cce1de17d41dcfa0bab6206)
---
 pkgs/by-name/pr/proftpd/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/proftpd/package.nix b/pkgs/by-name/pr/proftpd/package.nix
index cd8d7995bea3..f3845ec98b27 100644
--- a/pkgs/by-name/pr/proftpd/package.nix
+++ b/pkgs/by-name/pr/proftpd/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   libcap,
   libsodium,
   openssl,
@@ -28,7 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-TdPdZHQt6H58s/MblgWs2Dd4r8dgL09cC3hk77nkkQM=";
   };
 
-  patches = [ ./no-install-user.patch ];
+  patches = [
+    ./no-install-user.patch
+    (fetchpatch {
+      url = "https://github.com/proftpd/proftpd/commit/933abc9ae115ffc59e4b2a98495ec267bf341d23.diff?full_index=1";
+      hash = "sha256-f7TFjKX1/q1YFA1q2/K4KB+LPDaFGkyf75f6vjLDkXA=";
+    })
+  ];
 
   strictDeps = true;
   enableParallelBuilding = true;
