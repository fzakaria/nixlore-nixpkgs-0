From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencsg: fix runtime loading of libGL
Date: Sun, 29 Nov 2026 17:12:05 +0000
Message-ID: <595136.patch.be8e9d474ea2@nixpkgs.nixlore.dev>
In-Reply-To: <595136@nixpkgs.nixlore.dev>
References: <595136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595136/commits/be8e9d474ea2433890483e9e729b304d6cdf68dc
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/op/opencsg/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/op/opencsg/package.nix b/pkgs/by-name/op/opencsg/package.nix
index 92c93f11d440..8c56495e92d4 100644
--- a/pkgs/by-name/op/opencsg/package.nix
+++ b/pkgs/by-name/op/opencsg/package.nix
@@ -24,6 +24,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = lib.optionals stdenv.hostPlatform.isDarwin [ ./opencsgexample.patch ];
 
+  # The bundled glad loader dlopen()s libGL at runtime, which fails unless the
+  # application happens to have already loaded it, leaving all GL function
+  # pointers NULL.
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace src/glad/src/gl.cpp \
+      --replace-fail '"libGL.so.1",' '"${lib.getLib libGL}/lib/libGL.so.1",'
+  '';
+
   nativeBuildInputs = [ cmake ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
 
   buildInputs = [
