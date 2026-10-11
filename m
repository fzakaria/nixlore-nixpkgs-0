From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pistol: `make manpage` instead of manually run asciidoctor
Date: Sun, 11 Oct 2026 16:32:13 +0000
Message-ID: <572879.patch.227e17329015@nixpkgs.nixlore.dev>
In-Reply-To: <572879@nixpkgs.nixlore.dev>
References: <572879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572879/commits/227e17329015a569b6e0f9e539a9c0f7a97bfea6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pistol/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pistol/package.nix b/pkgs/by-name/pi/pistol/package.nix
index 0dc0052c9a7f..509aa9112413 100644
--- a/pkgs/by-name/pi/pistol/package.nix
+++ b/pkgs/by-name/pi/pistol/package.nix
@@ -32,7 +32,7 @@ buildGoModule (finalAttrs: {
     asciidoctor
   ];
   postInstall = ''
-    asciidoctor -b manpage -d manpage README.adoc
+    make manpage
     installManPage pistol.1
   '';
 
