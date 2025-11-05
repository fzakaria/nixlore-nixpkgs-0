From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marshmallow: fix build on i686-linux
Date: Wed, 05 Nov 2025 20:48:31 +0000
Message-ID: <458939.patch.c255012a0cef@nixpkgs.nixlore.dev>
In-Reply-To: <458939@nixpkgs.nixlore.dev>
References: <458939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458939/commits/c255012a0cefcb29bc8e7e5f5fe3d282efc9d9af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix has recently started using this package (transitively via
json-schema-for-humans) in the nix-manual, so it's prudent to fix it
on all supported systems.

(cherry picked from commit d329a02f9f3c98ac96d5cff17a77d95f73a59434)
---
 pkgs/development/python-modules/marshmallow/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/marshmallow/default.nix b/pkgs/development/python-modules/marshmallow/default.nix
index 4b67ac402089..0ab9cf7f5dab 100644
--- a/pkgs/development/python-modules/marshmallow/default.nix
+++ b/pkgs/development/python-modules/marshmallow/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   flit-core,
@@ -29,6 +30,11 @@ buildPythonPackage rec {
     simplejson
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isx86_32 [
+    # Raises a slightly different error than upstream expects: 'Timestamp is too large' instead of 'out of range'
+    "test_from_timestamp_with_overflow_value"
+  ];
+
   pythonImportsCheck = [ "marshmallow" ];
 
   meta = with lib; {
