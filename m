From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.fb-re2: drop
Date: Sat, 18 Oct 2025 15:57:50 +0000
Message-ID: <453259.patch.87b9f47d65aa@nixpkgs.nixlore.dev>
In-Reply-To: <453259@nixpkgs.nixlore.dev>
References: <453259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453259/commits/87b9f47d65aaf4c76698a8d3d039c7849a1ea610
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unmaintained upstream for 6 years. google-re2 is maintained and
provides a similar re2 module for re2 bindings.
---
 pkgs/by-name/re/re2/package.nix               |  2 +-
 .../python-modules/fb-re2/default.nix         | 40 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 2 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/development/python-modules/fb-re2/default.nix

diff --git a/pkgs/by-name/re/re2/package.nix b/pkgs/by-name/re/re2/package.nix
index 28e9bb9432b0..faa843290e1c 100644
--- a/pkgs/by-name/re/re2/package.nix
+++ b/pkgs/by-name/re/re2/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     inherit chromium grpc mercurial;
-    inherit (python3Packages) fb-re2 google-re2;
+    inherit (python3Packages) google-re2;
     haskell-re2 = haskellPackages.re2;
   };
 
diff --git a/pkgs/development/python-modules/fb-re2/default.nix b/pkgs/development/python-modules/fb-re2/default.nix
deleted file mode 100644
index 11defafe3953..000000000000
--- a/pkgs/development/python-modules/fb-re2/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchpatch,
-  fetchPypi,
-  re2,
-}:
-
-buildPythonPackage rec {
-  pname = "fb-re2";
-  version = "1.0.7";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "83b2c2cd58d3874e6e3a784cf4cf2f1a57ce1969e50180f92b010eea24ef26cf";
-  };
-
-  patches = [
-    # Bump stdlib to c++17 to fix build with recent re2
-    # https://github.com/facebook/pyre2/issues/24
-    # https://github.com/facebook/pyre2/pull/25
-    (fetchpatch {
-      url = "https://github.com/facebook/pyre2/pull/25/commits/08fb06ec3ccd412ca69483d27234684a04cb91a0.patch";
-      hash = "sha256-kzxE2AxpE1tJJK0dJgoFfVka9zy2u0HEqiHoS7DQDQ0=";
-    })
-  ];
-
-  buildInputs = [ re2 ];
-
-  # no tests in PyPI tarball
-  doCheck = false;
-
-  meta = {
-    description = "Python wrapper for Google's RE2";
-    homepage = "https://github.com/facebook/pyre2";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ivan ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a812d5dcb0c3..127121fbed1b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -726,6 +726,7 @@ mapAliases {
   ratelimiter = throw "ratelimiter has been removed, since it is unmaintained and broken"; # added 2023-10-21
   rauth = throw "rauth has beed removed, since it is unmaintained upstream"; # added 2024-07-27
   rdflib-jsonld = throw "rdflib-jsonld is not compatible with rdflib 6"; # added 2021-11-05
+  fb-re2 = throw "fb-re2 has been removed since it is unmaintained upstream, consider google-re2 instead"; # added 2025-10-18
   readme_renderer = readme-renderer; # added 2024-01-07
   recaptcha_client = throw "recaptcha_client has been removed since it is no longer maintained"; # added 2023-10-20
   recursivePthLoader = recursive-pth-loader; # added 2024-01-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e6b1806bb642..567e95c0828a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5133,8 +5133,6 @@ self: super: with self; {
 
   favicon = callPackage ../development/python-modules/favicon { };
 
-  fb-re2 = callPackage ../development/python-modules/fb-re2 { };
-
   fe25519 = callPackage ../development/python-modules/fe25519 { };
 
   feather-format = callPackage ../development/python-modules/feather-format { };
