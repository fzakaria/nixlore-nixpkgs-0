From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsonpath: fix build with system libgit2
Date: Wed, 11 Nov 2026 18:20:19 +0000
Message-ID: <586837.patch.0ece6b32d9a6@nixpkgs.nixlore.dev>
In-Reply-To: <586837@nixpkgs.nixlore.dev>
References: <586837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586837/commits/0ece6b32d9a6878a50b96f4bdfa7dbf06796ee55
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsonpath/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/rs/rsonpath/package.nix b/pkgs/by-name/rs/rsonpath/package.nix
index f4e49b6d6336..eb7ed78f3bca 100644
--- a/pkgs/by-name/rs/rsonpath/package.nix
+++ b/pkgs/by-name/rs/rsonpath/package.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  libgit2,
+  pkg-config,
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
@@ -19,6 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-PC35k3vwKP55VKZt1txKVajhfrJpFiEgJYA4lNe/U7U=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libgit2 ];
+
   cargoBuildFlags = [ "-p=rsonpath" ];
   cargoTestFlags = finalAttrs.cargoBuildFlags;
 
