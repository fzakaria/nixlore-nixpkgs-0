From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skodaconnect: drop
Date: Sun, 01 Nov 2026 19:01:44 +0000
Message-ID: <581885.patch.78a8b9cca35e@nixpkgs.nixlore.dev>
In-Reply-To: <581885@nixpkgs.nixlore.dev>
References: <581885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581885/commits/78a8b9cca35e66cfdbfffc94df49d68738114810
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [upstream repository](https://github.com/googleapis/python-api-core)
was archived on 14 March 2025. It also states that the package is
deprecated.
---
 .../python-modules/skodaconnect/default.nix   | 47 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/skodaconnect/default.nix

diff --git a/pkgs/development/python-modules/skodaconnect/default.nix b/pkgs/development/python-modules/skodaconnect/default.nix
deleted file mode 100644
index fb12a1f8654e..000000000000
--- a/pkgs/development/python-modules/skodaconnect/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  aiohttp,
-  beautifulsoup4,
-  buildPythonPackage,
-  cryptography,
-  fetchFromGitHub,
-  flit-core,
-  lxml,
-  pyjwt,
-}:
-
-buildPythonPackage rec {
-  pname = "skodaconnect";
-  version = "1.3.11";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "lendy007";
-    repo = "skodaconnect";
-    tag = version;
-    hash = "sha256-Cy2sXj8+t8lIqrKmI9Aa7tNEIvRArynU/02ajJ+tYHg=";
-  };
-
-  nativeBuildInputs = [ flit-core ];
-
-  propagatedBuildInputs = [
-    aiohttp
-    beautifulsoup4
-    cryptography
-    lxml
-    pyjwt
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "skodaconnect" ];
-
-  meta = {
-    description = "Python module to communicate with Skoda Connect";
-    homepage = "https://github.com/lendy007/skodaconnect";
-    changelog = "https://github.com/lendy007/skodaconnect/releases/tag/${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a6724a4add2f..6dfb3f73c4e9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -729,6 +729,7 @@ mapAliases {
   showit = throw "'showit' has been removed because the upstream is unmaintained"; # Added 2026-08-14
   sip_4 = throw "'sip_4' has been renamed to/replaced by 'sip4'"; # Converted to throw 2025-10-29
   sipsimple = lib.warnOnInstantiate "'sipsimple' has been renamed to 'python3-sipsimple' to fit upstream naming" python3-sipsimple; # added 2026-01-05
+  skodaconnect = throw "'skodaconnect' has been removed because the package is deprecated and the upstream is unmaintained"; # added 2026-11-01
   slackclient = throw "'slackclient' has been renamed to/replaced by 'slack-sdk'"; # Converted to throw 2025-10-29
   sleekxmpp = throw "'sleekxmpp' has been removed because it was deprecated in favor of 'slixmpp'"; # added 2026-01-19
   slicedimage = throw "'slicedimage' has been removed because it was unused"; # Added 2026-08-14
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c5353b3f346..70678bf97654 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19348,8 +19348,6 @@ self: super: with self; {
 
   sklearn2pmml = callPackage ../development/python-modules/sklearn2pmml { };
 
-  skodaconnect = callPackage ../development/python-modules/skodaconnect { };
-
   skops = callPackage ../development/python-modules/skops { };
 
   skorch = callPackage ../development/python-modules/skorch { };
