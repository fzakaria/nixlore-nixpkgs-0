From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eza: fix vendored system deps
Date: Tue, 06 Oct 2026 19:07:34 +0000
Message-ID: <570980.patch.b607f0b11686@nixpkgs.nixlore.dev>
In-Reply-To: <570980@nixpkgs.nixlore.dev>
References: <570980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570980/commits/b607f0b1168639363608ef956ce02762d2b2f1a1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ez/eza/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ez/eza/package.nix b/pkgs/by-name/ez/eza/package.nix
index fffd96089b3b..a5c9612795ba 100644
--- a/pkgs/by-name/ez/eza/package.nix
+++ b/pkgs/by-name/ez/eza/package.nix
@@ -6,6 +6,7 @@
   cmake,
   pandoc,
   pkg-config,
+  libgit2,
   zlib,
   installShellFiles,
   versionCheckHook,
@@ -29,13 +30,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-IRG+mVgU8ZZ8PsxZWqmf3ZjW8fGL0RD0CwIrjsL366I=";
 
+  env.LIBGIT2_NO_VENDOR = 1;
+
   nativeBuildInputs = [
     cmake
     pkg-config
     installShellFiles
     pandoc
   ];
-  buildInputs = [ zlib ];
+  buildInputs = [
+    libgit2
+    zlib
+  ];
 
   buildNoDefaultFeatures = true;
   buildFeatures = lib.optional gitSupport "git";
