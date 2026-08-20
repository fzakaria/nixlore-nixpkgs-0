From: "eztakesin" <qwquq@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] curl-impersonate: fix dylib install name on darwin
Date: Thu, 20 Aug 2026 04:45:19 +0000
Message-ID: <554592.patch.9da1a5ec6c87@nixpkgs.nixlore.dev>
In-Reply-To: <554592@nixpkgs.nixlore.dev>
References: <554592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554592/commits/9da1a5ec6c87b0def6717f4c99ca499fe95ba213
X-GitHub-Login: eztakesin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dylib kept upstream's @rpath install name, so every consumer that
links it records an @rpath reference with no LC_RPATH to resolve it and
fails at load time — notably python3Packages.curl-cffi (a yt-dlp
dependency) dies in pythonImportsCheck with "Library not loaded:
@rpath/libcurl-impersonate.4.dylib ... no LC_RPATH's found".

Run fixDarwinDylibNames so the install name becomes the absolute store
path; consumers then record that at link time with no changes needed on
their side.

Assisted-by: Claude Code (Claude Fable 5)
---
 pkgs/by-name/cu/curl-impersonate/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/cu/curl-impersonate/package.nix b/pkgs/by-name/cu/curl-impersonate/package.nix
index 6b3bdb4631a7..348ccf0f5585 100644
--- a/pkgs/by-name/cu/curl-impersonate/package.nix
+++ b/pkgs/by-name/cu/curl-impersonate/package.nix
@@ -12,6 +12,7 @@
   automake,
   libtool,
   unzip,
+  fixDarwinDylibNames,
   nixosTests,
 }:
 stdenv.mkDerivation rec {
@@ -47,6 +48,14 @@ stdenv.mkDerivation rec {
     automake
     libtool
     unzip
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Rewrite the dylib's install name to its absolute store path.
+    # Without this it keeps upstream's "@rpath/libcurl-impersonate.4.dylib",
+    # and every consumer linking it (e.g. python3Packages.curl-cffi's
+    # extension module, and through it yt-dlp) records an @rpath reference
+    # with no LC_RPATH set, failing at dlopen with "no LC_RPATH's found".
+    fixDarwinDylibNames
   ];
 
   # Upstream CMake build wants its own specific versions of
