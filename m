From: "wanderer" <martin@becze.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update LIBGIT2_NO_VENDOR in preBuild
Date: Fri, 11 Dec 2026 07:43:41 +0000
Message-ID: <600656.patch.62d9af7a6500@nixpkgs.nixlore.dev>
In-Reply-To: <600656@nixpkgs.nixlore.dev>
References: <600656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600656/commits/62d9af7a6500150d443c84cd06042a0f6fdbab11
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Override LIBGIT2_NO_VENDOR to use vendored libgit2.
---
 pkgs/by-name/ei/eigenwallet/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ei/eigenwallet/package.nix b/pkgs/by-name/ei/eigenwallet/package.nix
index 6647c416422a..93d9fee81547 100644
--- a/pkgs/by-name/ei/eigenwallet/package.nix
+++ b/pkgs/by-name/ei/eigenwallet/package.nix
@@ -123,9 +123,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   preBuild = ''
-    # libgit2-sys 0.17 (via vergen-git2) requires libgit2 1.8.x, older than
-    # pkgs.libgit2, so override cargoSetupHook's LIBGIT2_NO_VENDOR=1 and use
-    # the vendored copy.
     export LIBGIT2_NO_VENDOR=0
 
     pushd src-gui
