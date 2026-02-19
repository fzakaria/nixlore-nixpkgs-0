From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] hebbot: move NIX_CFLAGS_LINK vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 17:05:52 +0000
Message-ID: <492176.patch.4a3323dde789@nixpkgs.nixlore.dev>
In-Reply-To: <492176@nixpkgs.nixlore.dev>
References: <492176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492176/commits/4a3323dde789f77843275d6497792d6c5eee137f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hebbot/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/he/hebbot/package.nix b/pkgs/by-name/he/hebbot/package.nix
index ce1a2b6f57e9..8981a5d90c3a 100644
--- a/pkgs/by-name/he/hebbot/package.nix
+++ b/pkgs/by-name/he/hebbot/package.nix
@@ -40,13 +40,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     OPENSSL_NO_VENDOR = 1;
+    NIX_CFLAGS_LINK = toString [
+      "-L${lib.getLib openssl}/lib"
+      "-L${lib.getLib sqlite}/lib"
+    ];
   };
 
-  NIX_CFLAGS_LINK = [
-    "-L${lib.getLib openssl}/lib"
-    "-L${lib.getLib sqlite}/lib"
-  ];
-
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
