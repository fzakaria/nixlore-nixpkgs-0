From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flickrapi: drop
Date: Sun, 15 Nov 2026 21:18:40 +0000
Message-ID: <588753.patch.befcef7d3443@nixpkgs.nixlore.dev>
In-Reply-To: <588753@nixpkgs.nixlore.dev>
References: <588753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588753/commits/befcef7d34438dc293986050be0a5d90311c670c
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flickrapi/default.nix      | 75 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 77 deletions(-)
 delete mode 100644 pkgs/development/python-modules/flickrapi/default.nix

diff --git a/pkgs/development/python-modules/flickrapi/default.nix b/pkgs/development/python-modules/flickrapi/default.nix
deleted file mode 100644
index 21eb118f5558..000000000000
--- a/pkgs/development/python-modules/flickrapi/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  requests,
-  requests-toolbelt,
-  requests-oauthlib,
-  six,
-  pytestCheckHook,
-  responses,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "flickrapi";
-  version = "2.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "sybrenstuvel";
-    repo = "flickrapi";
-    rev = "version-${version}";
-    hash = "sha256-vRZrlXKI0UDdmDevh3XUngH4X8G3VlOCSP0z/rxhIgw=";
-  };
-
-  postPatch = ''
-    substituteInPlace tests/test_tokencache.py \
-      --replace-fail "assertEquals" "assertEqual" \
-      --replace-fail "assertNotEquals" "assertNotEqual"
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    requests
-    requests-toolbelt
-    requests-oauthlib
-    six
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    responses
-  ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
-  disabledTests = [
-    # Tests require network access
-    "test_default_format"
-    "test_etree_default_format"
-    "test_etree_format_error"
-    "test_etree_format_happy"
-    "test_explicit_format"
-    "test_json_callback_format"
-    "test_json_format"
-    "test_parsed_json_format"
-    "test_walk"
-    "test_xmlnode_format"
-    "test_xmlnode_format_error"
-    "test_upload"
-  ];
-
-  pythonImportsCheck = [ "flickrapi" ];
-
-  meta = {
-    description = "Python interface to the Flickr API";
-    homepage = "https://stuvel.eu/flickrapi";
-    changelog = "https://github.com/sybrenstuvel/flickrapi/blob/version-${version}/CHANGELOG.md";
-    license = lib.licenses.psfl;
-    maintainers = with lib.maintainers; [ obadz ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8e8b8b273e24..5bb8c5180acd 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -294,6 +294,7 @@ mapAliases {
   flask_testing = throw "'flask_testing' has been renamed to/replaced by 'flask-testing'"; # Converted to throw 2025-10-29
   flask_wtf = throw "'flask_wtf' has been renamed to/replaced by 'flask-wtf'"; # Converted to throw 2025-10-29
   flaskbabel = throw "'flaskbabel' has been renamed to/replaced by 'flask-babel'"; # Converted to throw 2025-10-29
+  flickrapi = throw "'flickrapi' has been removed as the upstream repository is archived"; # Added 2026-11-15
   flipr-api = throw "'flipr-api' has been removed as the upstream repository is archived"; # Added 2026-11-01
   flowlogs_reader = throw "'flowlogs_reader' has been renamed to/replaced by 'flowlogs-reader'"; # Converted to throw 2025-10-29
   flufl_bounce = throw "'flufl_bounce' has been renamed to/replaced by 'flufl-bounce'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf76aa3e0f89..21c8eb89cc46 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6471,8 +6471,6 @@ self: super: with self; {
 
   flexparser = callPackage ../development/python-modules/flexparser { };
 
-  flickrapi = callPackage ../development/python-modules/flickrapi { };
-
   flightradarapi = callPackage ../development/python-modules/flightradarapi { };
 
   flit = callPackage ../development/python-modules/flit { };
