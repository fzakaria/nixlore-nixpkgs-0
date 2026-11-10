From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obscura: fix build with system zstd
Date: Tue, 10 Nov 2026 20:42:15 +0000
Message-ID: <586380.patch.80f6b50df867@nixpkgs.nixlore.dev>
In-Reply-To: <586380@nixpkgs.nixlore.dev>
References: <586380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586380/commits/80f6b50df867ac3deaf3238ed0dc1a4d6a509d16
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obscura/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ob/obscura/package.nix b/pkgs/by-name/ob/obscura/package.nix
index cd9aaaa74036..cc08d5442377 100644
--- a/pkgs/by-name/ob/obscura/package.nix
+++ b/pkgs/by-name/ob/obscura/package.nix
@@ -10,6 +10,7 @@
   git,
   nix-update-script,
   versionCheckHook,
+  zstd,
   _experimental-update-script-combinators,
 }:
 
@@ -52,6 +53,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     openssl
+    zstd
   ];
 
   # Tests crash in Nix sandbox: all obscura-js tests create a V8 isolate
