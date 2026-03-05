From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cm-unicode: fix install phase
Date: Thu, 05 Mar 2026 09:40:03 +0000
Message-ID: <496829.patch.63f7cee6faa3@nixpkgs.nixlore.dev>
In-Reply-To: <496829@nixpkgs.nixlore.dev>
References: <496829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496829/commits/63f7cee6faa346152fab41c9f8455a1e37f26d16
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With "InstallPhase" capitalized it is not actually run.

"cm" should be a literal, not a variable.
---
 pkgs/by-name/cm/cm_unicode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cm/cm_unicode/package.nix b/pkgs/by-name/cm/cm_unicode/package.nix
index 8d5751b9d25a..e478b1636ad4 100644
--- a/pkgs/by-name/cm/cm_unicode/package.nix
+++ b/pkgs/by-name/cm/cm_unicode/package.nix
@@ -16,10 +16,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ installFonts ];
 
-  InstallPhase = ''
+  installPhase = ''
     runHook preInstall
 
-    install -m444 -Dt $out/share/doc/$cm-unicode-${finalAttrs.version}    README FontLog.txt
+    install -m444 -Dt $out/share/doc/cm-unicode-${finalAttrs.version}    README FontLog.txt
 
     runHook postInstall
   '';
