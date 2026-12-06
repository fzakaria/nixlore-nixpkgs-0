From: "David Knaack" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starship: 1.27.0 -> 1.28.0
Date: Sun, 06 Dec 2026 14:49:45 +0000
Message-ID: <598329.patch.10f6e250778a@nixpkgs.nixlore.dev>
In-Reply-To: <598329@nixpkgs.nixlore.dev>
References: <598329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598329/commits/10f6e250778a51ea7fdcec513550bea14e6e03dc
X-GitHub-Login: davidkna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
