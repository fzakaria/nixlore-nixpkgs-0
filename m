From: "Lyn" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sieve-editor-gui: preserve symlinks in electronZip
Date: Mon, 02 Nov 2026 14:14:52 +0000
Message-ID: <582246.patch.395e652fea22@nixpkgs.nixlore.dev>
In-Reply-To: <582246@nixpkgs.nixlore.dev>
References: <582246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582246/commits/395e652fea229b139a4622372262a0c181c6e53e
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sieve-editor-gui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
index 395532a08e5a..6768764bb44e 100644
--- a/pkgs/by-name/si/sieve-editor-gui/package.nix
+++ b/pkgs/by-name/si/sieve-editor-gui/package.nix
@@ -25,7 +25,7 @@ let
         chmod -R u+w electron-dist
 
         cd electron-dist
-        zip -0Xqr $out/electron-v${electron.version}-darwin-${electronArch}.zip .
+        zip -0Xqry $out/electron-v${electron.version}-darwin-${electronArch}.zip .
       '';
 in
 
