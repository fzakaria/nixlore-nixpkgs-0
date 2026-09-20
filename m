From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schemesh: 1.0.1 -> 1.0.2
Date: Sun, 20 Sep 2026 19:09:17 +0000
Message-ID: <565312.patch.ae6418bc0aae@nixpkgs.nixlore.dev>
In-Reply-To: <565312@nixpkgs.nixlore.dev>
References: <565312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565312/commits/ae6418bc0aae217b5bf664ccc98c5a93869a751e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schemesh/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sc/schemesh/package.nix b/pkgs/by-name/sc/schemesh/package.nix
index eee9e79e84bf..ba91aab0b732 100644
--- a/pkgs/by-name/sc/schemesh/package.nix
+++ b/pkgs/by-name/sc/schemesh/package.nix
@@ -11,20 +11,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "schemesh";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "cosmos72";
     repo = "schemesh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Sk2AZXd5kBR3Er8GeVm+10BaLwFL9k0v5Uk5CmuWv6o=";
+    hash = "sha256-EeFj2//vqYFwiFxK1NSoK1t49i0i7W3MMWLr2Dk5oSk=";
   };
 
-  postPatch = ''
-    # https://github.com/cosmos72/schemesh/commit/696ba7c24737cd436bb4d8bfa9ec1ea517681403
-    substituteInPlace c/dir.c --replace-fail PATH_MAX 1024
-  '';
-
   preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # error initializing POSIX subsystem: dup2(0, tty_fd) failed with error Bad file descriptor
     ulimit -n 128
