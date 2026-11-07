From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] aws-lc: respect $NIX_BUILD_CORES for tests
Date: Sat, 07 Nov 2026 14:11:15 +0000
Message-ID: <584503.patch.3bfbd3d9f548@nixpkgs.nixlore.dev>
In-Reply-To: <584503@nixpkgs.nixlore.dev>
References: <584503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584503/commits/3bfbd3d9f548648efb46d921f02f783f4af14ff0
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-lc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 1c8fc7d15e13..1541d4f7d684 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -115,6 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = enableTests;
   checkTarget = "run_tests";
+  preCheck = "export AWS_LC_NUM_TEST_WORKERS=$NIX_BUILD_CORES";
 
   postInstall = ''
     moveToOutput lib/crypto/cmake "$dev"
