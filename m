From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] yek: fix build by using vendored libgit2
Date: Sat, 14 Nov 2026 01:42:56 +0000
Message-ID: <587931.patch.118c7ff9e2cc@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/118c7ff9e2ccbfe1c06dc51b0a2585e97cf2b7c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: cargoSetupHook sets LIBGIT2_NO_VENDOR=1 since #537108, but libgit2-sys 0.16 needs libgit2 1.7 while nixpkgs has libgit2 1.9, so the build script finds no compatible system libgit2 and aborts. Upstream still pins the old libgit2-sys.

Fix: Set LIBGIT2_NO_VENDOR=0 in preBuild so libgit2-sys uses its bundled copy.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/ye/yek/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ye/yek/package.nix b/pkgs/by-name/ye/yek/package.nix
index bdd66192fc98..dc6c542f8525 100644
--- a/pkgs/by-name/ye/yek/package.nix
+++ b/pkgs/by-name/ye/yek/package.nix
@@ -28,6 +28,11 @@ rustPlatform.buildRustPackage {
 
   env.OPENSSL_NO_VENDOR = 1;
 
+  # libgit2-sys 0.16 needs libgit2 1.7, nixpkgs has 1.9: use the bundled copy
+  preBuild = ''
+    export LIBGIT2_NO_VENDOR=0
+  '';
+
   # Tests using git fail
   # Skipping individual checks causes failure as `--skip` flags
   # end up passed to executable
