From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] zammad: adjust meta.changelog to remove trailing zero from version number
Date: Tue, 29 Sep 2026 13:43:24 +0000
Message-ID: <568263.patch.028740305329@nixpkgs.nixlore.dev>
In-Reply-To: <568263@nixpkgs.nixlore.dev>
References: <568263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568263/commits/0287403053290acc1a7b8991aae319a1c01ada69
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed while packaging zammad 7.20 in https://github.com/NixOS/nixpkgs/pull/568263#discussion_r4134877446
---
 pkgs/by-name/za/zammad/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index 3fcd20e72ea6..1b78c6c3fbbd 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -134,7 +134,9 @@ stdenvNoCC.mkDerivation {
   };
 
   meta = {
-    changelog = "https://zammad.com/en/product/releases/${lib.replaceString "." "-" version}";
+    changelog = "https://zammad.com/en/product/releases/${
+      lib.replaceString "." "-" (lib.removeSuffix ".0" version)
+    }";
     description = "Web-based, open source user support/ticketing solution";
     homepage = "https://zammad.org";
     license = lib.licenses.agpl3Plus;
