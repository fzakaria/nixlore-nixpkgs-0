From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corepack: fix build
Date: Mon, 02 Mar 2026 23:43:54 +0000
Message-ID: <496015.patch.d15659a3cd75@nixpkgs.nixlore.dev>
In-Reply-To: <496015@nixpkgs.nixlore.dev>
References: <496015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496015/commits/d15659a3cd7554bff30bb76f5d8870b422bf8160
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corepack/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
index 6b20aacfe413..6188b7fb84e8 100644
--- a/pkgs/by-name/co/corepack/package.nix
+++ b/pkgs/by-name/co/corepack/package.nix
@@ -8,6 +8,7 @@
   nix-update-script,
   versionCheckHook,
   fetchpatch2,
+  writeScriptBin,
 }:
 
 let
@@ -94,6 +95,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [
     cacert
     versionCheckHook
+    (writeScriptBin "corepack" "") # Some tests expect to find a `corepack` in the PATH
   ];
   # Built-in SQLite support is only available in Node.js 22+, and required to run the tests.
   preInstallCheck = lib.optional (lib.versionAtLeast nodejs.version "22") ''
