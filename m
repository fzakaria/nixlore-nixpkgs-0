From: "David Knaack" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starship: 1.27.0 -> 1.28.0
Date: Wed, 09 Dec 2026 22:24:12 +0000
Message-ID: <600056.patch.4576eb4ec8a5@nixpkgs.nixlore.dev>
In-Reply-To: <600056@nixpkgs.nixlore.dev>
References: <600056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600056/commits/4576eb4ec8a51dfeb8203f9eca188b940a958ed5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 10f6e250778a51ea7fdcec513550bea14e6e03dc)
---
 pkgs/by-name/st/starship/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
index 5703d6fa87cc..ecd25244eb89 100644
--- a/pkgs/by-name/st/starship/package.nix
+++ b/pkgs/by-name/st/starship/package.nix
@@ -8,21 +8,25 @@
   gitMinimal,
   nixosTests,
   buildPackages,
+  bashInteractive,
   tzdata,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "starship";
-  version = "1.27.0";
+  version = "1.28.0";
 
   src = fetchFromGitHub {
     owner = "starship";
     repo = "starship";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Aq79POUoeKnG/gNG3rpmayhER61kiUCE8gsHGbvT66w=";
+    hash = "sha256-T9jsLabtKJlU4fJgbAyozN81iV9kUSmqFXsYXOpnqEI=";
   };
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    bashInteractive
+  ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     writableTmpDirAsHomeHook
@@ -55,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ''
   );
 
-  cargoHash = "sha256-m5UbV/9SpTpBga+PDaqwWi9k9W5BUZ+rz+t5dliJyjM=";
+  cargoHash = "sha256-JaybKwuF/XlJn9kckEgcs7uYhFUrsG6a2tAC+n4PvS4=";
 
   nativeCheckInputs = [
     gitMinimal
