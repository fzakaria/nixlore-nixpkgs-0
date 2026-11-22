From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/30] atomgit-cli: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:31 +0000
Message-ID: <591897.patch.f6955ad0cf36@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/f6955ad0cf365af33aedb4c4ad921e10a778349c
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/at/atomgit-cli/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/atomgit-cli/package.nix b/pkgs/by-name/at/atomgit-cli/package.nix
index 18690c5cc2f2..ab07489902ee 100644
--- a/pkgs/by-name/at/atomgit-cli/package.nix
+++ b/pkgs/by-name/at/atomgit-cli/package.nix
@@ -46,7 +46,12 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = _experimental-update-script-combinators.sequence [
     (gitUpdater { rev-prefix = "v"; }).command
-    (nix-update-script { extraArgs = [ "--version=skip" ]; })
+    (nix-update-script {
+      extraArgs = [
+        "--version=skip"
+        "--no-src"
+      ];
+    })
   ];
 
   postFixup = ''
