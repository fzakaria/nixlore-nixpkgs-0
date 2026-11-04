From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _7kaa: fix build with strictDeps
Date: Wed, 04 Nov 2026 03:44:38 +0000
Message-ID: <582977.patch.34e02bed43a6@nixpkgs.nixlore.dev>
In-Reply-To: <582977@nixpkgs.nixlore.dev>
References: <582977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582977/commits/34e02bed43a659dee3fa7ad0f6d84f2429dd2d9d
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_7/_7kaa/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/_7/_7kaa/package.nix b/pkgs/by-name/_7/_7kaa/package.nix
index 7f54855fbe31..f7161b55e7f2 100644
--- a/pkgs/by-name/_7/_7kaa/package.nix
+++ b/pkgs/by-name/_7/_7kaa/package.nix
@@ -40,6 +40,9 @@ gccStdenv.mkDerivation (finalAttrs: {
   pname = "7kaa";
   inherit version;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchgit {
     url = "https://git.code.sf.net/p/skfans/7kaa";
     tag = "v${finalAttrs.version}";
@@ -51,12 +54,12 @@ gccStdenv.mkDerivation (finalAttrs: {
     autoconf-archive
     makeWrapper
     pkg-config
+    SDL2
   ];
 
   buildInputs = [
     openal
     enet
-    SDL2
     curl
     gettext
     libiconv
