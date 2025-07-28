From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ripasso-cursive: use `writableTmpDirAsHomeHook`
Date: Mon, 28 Jul 2025 16:23:31 +0000
Message-ID: <429128.patch.63eee198a635@nixpkgs.nixlore.dev>
In-Reply-To: <429128@nixpkgs.nixlore.dev>
References: <429128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429128/commits/63eee198a63516dd2dc09c6a10664777340d206b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripasso-cursive/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ri/ripasso-cursive/package.nix b/pkgs/by-name/ri/ripasso-cursive/package.nix
index 482d62fdfc58..b3ea8c3a235c 100644
--- a/pkgs/by-name/ri/ripasso-cursive/package.nix
+++ b/pkgs/by-name/ri/ripasso-cursive/package.nix
@@ -9,6 +9,7 @@
   installShellFiles,
   pkg-config,
   python3,
+  writableTmpDirAsHomeHook,
 
   # buildInputs
   libgpg-error,
@@ -44,6 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
     python3
     rustPlatform.bindgenHook
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
@@ -54,10 +56,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     xorg.libxcb
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     # Fails in the darwin sandbox with:
     # Attempted to create a NULL object.
