From: "Proteus Qian" <sudaku233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nuclear: remove mock xattr workaround for Darwin builds
Date: Thu, 21 May 2026 17:57:40 +0000
Message-ID: <522744.patch.6b36e47aa645@nixpkgs.nixlore.dev>
In-Reply-To: <522744@nixpkgs.nixlore.dev>
References: <522744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522744/commits/6b36e47aa645966d4ac1e9b9dfc840e6d215967a
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Proteus Qian <sudaku233@outlook.com>
---
 pkgs/by-name/nu/nuclear/package.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/by-name/nu/nuclear/package.nix b/pkgs/by-name/nu/nuclear/package.nix
index 47ecd1f66bfa..8a14dd7fbbfa 100644
--- a/pkgs/by-name/nu/nuclear/package.nix
+++ b/pkgs/by-name/nu/nuclear/package.nix
@@ -46,20 +46,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoRoot = "packages/player/src-tauri";
 
-  preBuild = lib.optionals stdenv.hostPlatform.isDarwin ''
-    mkdir -p $TMPDIR/mock_bin
-
-    # Create a fake `xattr` that simply exits with 0 (success)
-    cat << 'EOF' > $TMPDIR/mock_bin/xattr
-    #!/usr/bin/env bash
-    exit 0
-    EOF
-
-    chmod +x $TMPDIR/mock_bin/xattr
-
-    export PATH="$TMPDIR/mock_bin:$PATH"
-  '';
-
   postPatch =
     let
       tauriConfJson = "${finalAttrs.cargoRoot}/tauri.conf.json";
