From: =?utf-8?q?Thorbj=C3=B8rn_Lindeijer?= <bjorn@lindeijer.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripasso-cursive: fix build by using vendored libgit2
Date: Mon, 09 Nov 2026 13:33:39 +0000
Message-ID: <585463.patch.067fcdade4a2@nixpkgs.nixlore.dev>
In-Reply-To: <585463@nixpkgs.nixlore.dev>
References: <585463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585463/commits/067fcdade4a25db9615f4582433391abd0fb613c
X-GitHub-Login: bjorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargoSetupHook now sets LIBGIT2_NO_VENDOR=1 (#537108), but
ripasso-cursive's libgit2-sys 0.17 only accepts libgit2 1.8.x while
pkgs.libgit2 is 1.9. Re-export LIBGIT2_NO_VENDOR=0 so the bundled libgit2
is used again.

Assisted-by: Devin CLI (Claude Opus 5.5)
---
 pkgs/by-name/ri/ripasso-cursive/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ri/ripasso-cursive/package.nix b/pkgs/by-name/ri/ripasso-cursive/package.nix
index fb5e4b50300b..5f0ceddd00a9 100644
--- a/pkgs/by-name/ri/ripasso-cursive/package.nix
+++ b/pkgs/by-name/ri/ripasso-cursive/package.nix
@@ -56,6 +56,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxcb
   ];
 
+  # libgit2-sys 0.17 requires libgit2 1.8.x, older than pkgs.libgit2, so
+  # override cargoSetupHook's LIBGIT2_NO_VENDOR=1 and use the vendored copy.
+  preBuild = ''
+    export LIBGIT2_NO_VENDOR=0
+  '';
+
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     # Fails in the darwin sandbox with:
     # Attempted to create a NULL object.
