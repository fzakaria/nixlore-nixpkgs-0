From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stax: use libgit2 over vendored version
Date: Tue, 06 Oct 2026 23:28:35 +0000
Message-ID: <571102.patch.ba413b809587@nixpkgs.nixlore.dev>
In-Reply-To: <571102@nixpkgs.nixlore.dev>
References: <571102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571102/commits/ba413b80958762b8177c779cb543e0e284d50ab4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/st/stax/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/stax/package.nix b/pkgs/by-name/st/stax/package.nix
index 05c73e4861b9..8bd9614d8569 100644
--- a/pkgs/by-name/st/stax/package.nix
+++ b/pkgs/by-name/st/stax/package.nix
@@ -6,6 +6,7 @@
   versionCheckHook,
   perl,
   pkg-config,
+  libgit2,
   openssl,
   libiconv,
 }:
@@ -21,6 +22,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-ItRt0J2nR94nmg9L6Pion/OB7wW7mmMFE5CHZmr2Yvs=";
   };
 
+  env.LIBGIT2_NO_VENDOR = 1;
+
   postPatch = ''
     # Remove darwin linker override that breaks nix builds
     rm -f .cargo/config.toml
@@ -32,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    libgit2
     openssl
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
