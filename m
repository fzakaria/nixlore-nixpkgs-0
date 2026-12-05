From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yapesdl: fix build on darwin
Date: Sat, 05 Dec 2026 08:15:53 +0000
Message-ID: <597841.patch.cf077a821109@nixpkgs.nixlore.dev>
In-Reply-To: <597841@nixpkgs.nixlore.dev>
References: <597841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597841/commits/cf077a821109c965084e2265b49013cf312a3dfa
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ya/yapesdl/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yapesdl/package.nix b/pkgs/by-name/ya/yapesdl/package.nix
index 753258bfdda3..b5d1fd8e49e4 100644
--- a/pkgs/by-name/ya/yapesdl/package.nix
+++ b/pkgs/by-name/ya/yapesdl/package.nix
@@ -17,6 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-vCScQmkODKZKbvrauuR9WNTjjKEvlomfzB0QifHxSVs=";
   };
 
+  # The Xcode resources directory yapeSDL clashes with the yapesdl binary on
+  # case-insensitive file systems; the Makefile build doesn't use it
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    rm -r yapeSDL
+  '';
+
   nativeBuildInputs = [
     SDL2
     pkg-config
@@ -50,6 +56,5 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "yapesdl";
     maintainers = [ ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
