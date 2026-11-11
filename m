From: "abc12345d" <44512722+abc12345d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code: use system oniguruma
Date: Wed, 11 Nov 2026 20:41:41 +0000
Message-ID: <586897.patch.6e47973f1cea@nixpkgs.nixlore.dev>
In-Reply-To: <586897@nixpkgs.nixlore.dev>
References: <586897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586897/commits/6e47973f1cea1d76109a3106f74b3d92ee5bc382
X-GitHub-Login: abc12345d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/code/package.nix b/pkgs/by-name/co/code/package.nix
index 8c897dc90058..29b45d453336 100644
--- a/pkgs/by-name/co/code/package.nix
+++ b/pkgs/by-name/co/code/package.nix
@@ -7,6 +7,7 @@
   rustPlatform,
   stdenvNoCC,
   versionCheckHook,
+  oniguruma,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -30,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
     openssl
+    oniguruma
   ];
 
   env.CODE_VERSION = finalAttrs.version;
