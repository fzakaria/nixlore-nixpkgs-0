From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balatro-mod-manager: add meta.problems.removal
Date: Mon, 02 Nov 2026 23:04:32 +0000
Message-ID: <582451.patch.fd08b1f12c32@nixpkgs.nixlore.dev>
In-Reply-To: <582451@nixpkgs.nixlore.dev>
References: <582451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582451/commits/fd08b1f12c32c4600e8c35feafeafee9627d4d7b
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: BMM has been dropped on unstable

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/ba/balatro-mod-manager/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ba/balatro-mod-manager/package.nix b/pkgs/by-name/ba/balatro-mod-manager/package.nix
index 6f9a59f26eb5..b15cdfbbd08e 100644
--- a/pkgs/by-name/ba/balatro-mod-manager/package.nix
+++ b/pkgs/by-name/ba/balatro-mod-manager/package.nix
@@ -100,6 +100,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "A mod manager for the game Balatro";
     homepage = "https://balatro-mod-manager.dasguney.com/";
     license = lib.licenses.gpl3Plus;
+    problems.removal = {
+      message = ''
+        BMM has been discontinued as of Sep 29, 2026 and will be removed starting with Nixpkgs 26.11.
+        Please switch to r2modman as an alternative.
+      '';
+      urls = [
+        "https://github.com/skyline69/balatro-mod-manager/blob/c06dd673d960e855cdf0c5b2630448b062650627/README.md"
+      ];
+    };
     platforms = lib.intersectLists lib.platforms.linux (lib.platforms.x86_64 ++ lib.platforms.aarch64);
     maintainers = with lib.maintainers; [
       mhdask
