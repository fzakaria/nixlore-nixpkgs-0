From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] civetweb: use versionCheckHook at installCheckPhase
Date: Thu, 10 Sep 2026 17:22:22 +0000
Message-ID: <561959.patch.c6211eb66e6c@nixpkgs.nixlore.dev>
In-Reply-To: <561959@nixpkgs.nixlore.dev>
References: <561959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561959/commits/c6211eb66e6cfd9729052068ef3f9b11612b1c38
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/civetweb/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ci/civetweb/package.nix b/pkgs/by-name/ci/civetweb/package.nix
index 977cf226ccab..92957e569bd2 100644
--- a/pkgs/by-name/ci/civetweb/package.nix
+++ b/pkgs/by-name/ci/civetweb/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   cmake,
   zlib,
+  versionCheckHook,
 
   withZlib ? false,
   withUnixSockets ? false,
@@ -39,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-I";
+
   nativeBuildInputs = [
     cmake
   ];
