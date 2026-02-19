From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/50] python3Packages.zstd: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 21:40:49 +0000
Message-ID: <492257.patch.a2cccbb61ead@nixpkgs.nixlore.dev>
In-Reply-To: <492257@nixpkgs.nixlore.dev>
References: <492257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492257/commits/a2cccbb61eada33008640c9c403cba420470f917
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zstd/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/zstd/default.nix b/pkgs/development/python-modules/zstd/default.nix
index a2b7a7ed3006..b2ad8de91863 100644
--- a/pkgs/development/python-modules/zstd/default.nix
+++ b/pkgs/development/python-modules/zstd/default.nix
@@ -33,10 +33,12 @@ buildPythonPackage rec {
     "--library-dirs=${zstd}/lib"
   ];
 
-  # Running tests via setup.py triggers an attempt to recompile with the vendored zstd
-  ZSTD_EXTERNAL = 1;
-  VERSION = zstd.version;
-  PKG_VERSION = version;
+  env = {
+    # Running tests via setup.py triggers an attempt to recompile with the vendored zstd
+    ZSTD_EXTERNAL = 1;
+    VERSION = zstd.version;
+    PKG_VERSION = version;
+  };
 
   nativeCheckInputs = [ pytest ];
   checkPhase = ''
