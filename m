From: "Jade Wilk" <j.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intellij-idea: use jetbrains.jdk with jcef
Date: Wed, 25 Nov 2026 15:59:07 +0000
Message-ID: <593143.patch.b505eeea152e@nixpkgs.nixlore.dev>
In-Reply-To: <593143@nixpkgs.nixlore.dev>
References: <593143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593143/commits/b505eeea152e8969f40a4a0884977b11078eb097
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intellij-idea/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/in/intellij-idea/package.nix b/pkgs/by-name/in/intellij-idea/package.nix
index 1aa174138f8c..3287174759fe 100644
--- a/pkgs/by-name/in/intellij-idea/package.nix
+++ b/pkgs/by-name/in/intellij-idea/package.nix
@@ -29,11 +29,7 @@ jetbrains.mkJetBrainsProduct {
   src = fetchurl (versionInfo.urls.${system} or (throw "Unsupported system: ${system}"));
 
   # the jdk is bundled on Darwin.
-  jdk =
-    if lib.meta.availableOn stdenv.hostPlatform jetbrains.jdk-no-jcef then
-      jetbrains.jdk-no-jcef
-    else
-      null;
+  jdk = if lib.meta.availableOn stdenv.hostPlatform jetbrains.jdk then jetbrains.jdk else null;
 
   extraLdPath = [ zlib ];
   extraWrapperArgs = [
