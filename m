From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/39] dart.super_native_extensions: enable strictDeps, structuredAttrs
Date: Sun, 13 Sep 2026 16:10:26 +0000
Message-ID: <562933.patch.7a1c1ffd7eb8@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/7a1c1ffd7eb89c81fef6d4c1b43081d1f20b1245
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../super_native_extensions/default.nix                       | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix b/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix
index 37454836f44a..d1fd067aa7e0 100644
--- a/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix
@@ -77,6 +77,8 @@ stdenv.mkDerivation {
   inherit version src;
   inherit (src) passthru;
 
+  strictDeps = true;
+
   installPhase = ''
     runHook preInstall
 
@@ -92,4 +94,6 @@ stdenv.mkDerivation {
 
     runHook postInstall
   '';
+
+  __structuredAttrs = true;
 }
