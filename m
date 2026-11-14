From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] felix-fm: fix build by using vendored libgit2
Date: Sat, 14 Nov 2026 01:42:52 +0000
Message-ID: <587931.patch.194ef34d5059@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/194ef34d5059d719f032111e07715b79388c2fdc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: cargoSetupHook sets LIBGIT2_NO_VENDOR=1 since #537108, but libgit2-sys 0.17 needs libgit2 1.8 while nixpkgs has libgit2 1.9, so the build script finds no compatible system libgit2 and aborts. Upstream still pins the old libgit2-sys.

Fix: Set LIBGIT2_NO_VENDOR=0 in preBuild so libgit2-sys uses its bundled copy.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/fe/felix-fm/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fe/felix-fm/package.nix b/pkgs/by-name/fe/felix-fm/package.nix
index ddcc07ec5516..11b1cbf882e1 100644
--- a/pkgs/by-name/fe/felix-fm/package.nix
+++ b/pkgs/by-name/fe/felix-fm/package.nix
@@ -41,6 +41,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFeatures = [ "zstd/pkg-config" ];
 
+  # libgit2-sys 0.17 needs libgit2 1.8, nixpkgs has 1.9: use the bundled copy
+  preBuild = ''
+    export LIBGIT2_NO_VENDOR=0
+  '';
+
   checkFlags = [
     # extra test files not shipped with the repository
     "--skip=functions::tests::test_list_up_contents"
