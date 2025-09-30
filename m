From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libiio: fix build on Darwin
Date: Tue, 30 Sep 2025 00:25:50 +0000
Message-ID: <447351.patch.d8b3346300e3@nixpkgs.nixlore.dev>
In-Reply-To: <447351@nixpkgs.nixlore.dev>
References: <447351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447351/commits/d8b3346300e343c0af8f33e2b3e2cb06c17eff5f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The framework is not built on Darwin; always link against the dylib.
---
 pkgs/by-name/li/libiio/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libiio/package.nix b/pkgs/by-name/li/libiio/package.nix
index 1c0690012b57..0add09932f8c 100644
--- a/pkgs/by-name/li/libiio/package.nix
+++ b/pkgs/by-name/li/libiio/package.nix
@@ -83,6 +83,11 @@ stdenv.mkDerivation rec {
   + lib.optionalString pythonSupport ''
     # Hardcode path to the shared library into the bindings.
     sed "s#@libiio@#$lib/lib/libiio${stdenv.hostPlatform.extensions.sharedLibrary}#g" ${./hardcode-library-path.patch} | patch -p1
+  ''
+  + lib.optionalString (pythonSupport && stdenv.hostPlatform.isDarwin) ''
+    # Because we’re not building the framework, always use the dylib.
+    substituteInPlace bindings/python/setup.py.cmakein \
+      --replace-fail '"iio" if "Darwin" in _system() else' ""
   '';
 
   postInstall = lib.optionalString pythonSupport ''
