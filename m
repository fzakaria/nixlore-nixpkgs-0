From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cargo-bisect-rustc: use nix-update-script
Date: Sat, 28 Mar 2026 20:26:34 +0000
Message-ID: <504482.patch.6e86bbb0d027@nixpkgs.nixlore.dev>
In-Reply-To: <504482@nixpkgs.nixlore.dev>
References: <504482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504482/commits/6e86bbb0d027c8a06582f35fb7a0ecba2ab4b6ce
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-bisect-rustc/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-bisect-rustc/package.nix b/pkgs/by-name/ca/cargo-bisect-rustc/package.nix
index 960350f94d4a..c7b9977402fc 100644
--- a/pkgs/by-name/ca/cargo-bisect-rustc/package.nix
+++ b/pkgs/by-name/ca/cargo-bisect-rustc/package.nix
@@ -8,6 +8,7 @@
   runCommand,
   patchelf,
   zlib,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -50,6 +51,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=test_github" # requires internet
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Bisects rustc, either nightlies or CI artifacts";
     mainProgram = "cargo-bisect-rustc";
