From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code: fix build on darwin
Date: Sat, 05 Dec 2026 21:37:24 +0000
Message-ID: <598112.patch.78fc58ee50dd@nixpkgs.nixlore.dev>
In-Reply-To: <598112@nixpkgs.nixlore.dev>
References: <598112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598112/commits/78fc58ee50dd32fd700f1cad8f0afd507709a05c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/co/code/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/code/package.nix b/pkgs/by-name/co/code/package.nix
index 29b45d453336..ba7e7eb243d3 100644
--- a/pkgs/by-name/co/code/package.nix
+++ b/pkgs/by-name/co/code/package.nix
@@ -25,13 +25,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-tvice1qSse6VLnJNzqEBzJsiPqMYJKg3cbu34+0ovxU=";
 
-  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
-    pkg-config
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
-    openssl
+  buildInputs = [
     oniguruma
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    openssl
   ];
 
   env.CODE_VERSION = finalAttrs.version;
