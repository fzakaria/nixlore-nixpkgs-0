From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] readest: drop the desktop Exec workaround
Date: Thu, 03 Dec 2026 00:13:36 +0000
Message-ID: <596864.patch.8dda956ec7e5@nixpkgs.nixlore.dev>
In-Reply-To: <596864@nixpkgs.nixlore.dev>
References: <596864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596864/commits/8dda956ec7e526e099bcf85dfe9f7c92ae72de0c
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/readest/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index cd1699c9c34d..688e212017b1 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -156,13 +156,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pnpm --filter @readest/readest-app build
   '';
 
-  postInstall = ''
-    # Pass OAuth callback URLs and opened files to the application.
-    # Remove once cargo-tauri includes https://github.com/tauri-apps/tauri/pull/15929.
-    substituteInPlace "$out/share/applications/readest.desktop" \
-      --replace-fail $'Exec=readest\n' $'Exec=readest %U\n'
-  '';
-
   preFixup = ''
     addAutoPatchelfSearchPath --no-recurse ${finalAttrs.passthru.cefPath}
 
