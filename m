From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.slicedimage: drop
Date: Thu, 13 Aug 2026 23:27:38 +0000
Message-ID: <552473.patch.7d1a23f70a83@nixpkgs.nixlore.dev>
In-Reply-To: <552473@nixpkgs.nixlore.dev>
References: <552473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552473/commits/7d1a23f70a83ca43c351ab30575b0ebbd09a6642
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slicedimage/default.nix    | 53 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/development/python-modules/slicedimage/default.nix

diff --git a/pkgs/development/python-modules/slicedimage/default.nix b/pkgs/development/python-modules/slicedimage/default.nix
deleted file mode 100644
index c770f9cd8e70..000000000000
--- a/pkgs/development/python-modules/slicedimage/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  boto3,
-  diskcache,
-  packaging,
-  numpy,
-  requests,
-  scikit-image,
-  six,
-  pytestCheckHook,
-  tifffile,
-}:
-
-buildPythonPackage rec {
-  pname = "slicedimage";
-  version = "4.1.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "spacetx";
-    repo = "slicedimage";
-    rev = version;
-    sha256 = "1vpg8varvfx0nj6xscdfm7m118hzsfz7qfzn28r9rsfvrhr0dlcw";
-  };
-
-  propagatedBuildInputs = [
-    boto3
-    diskcache
-    packaging
-    numpy
-    requests
-    scikit-image
-    six
-    tifffile
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  # Ignore tests which require setup, check again if disabledTestFiles can be used
-  disabledTestPaths = [ "tests/io_" ];
-
-  pythonImportsCheck = [ "slicedimage" ];
-
-  meta = {
-    description = "Library to access sliced imaging data";
-    mainProgram = "slicedimage";
-    homepage = "https://github.com/spacetx/slicedimage";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4557087b66d4..10a3efcd75a2 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -662,6 +662,7 @@ mapAliases {
   sipsimple = lib.warnOnInstantiate "'sipsimple' has been renamed to 'python3-sipsimple' to fit upstream naming" python3-sipsimple; # added 2026-01-05
   slackclient = throw "'slackclient' has been renamed to/replaced by 'slack-sdk'"; # Converted to throw 2025-10-29
   sleekxmpp = throw "'sleekxmpp' has been removed because it was deprecated in favor of 'slixmpp'"; # added 2026-01-19
+  slicedimage = throw "'slicedimage' has been removed because it was unused"; # Added 2026-08-14
   smart_open = throw "'smart_open' has been renamed to/replaced by 'smart-open'"; # Converted to throw 2025-10-29
   smpp_pdu = throw "'smpp_pdu' has been renamed to/replaced by 'smpp-pdu'"; # Converted to throw 2025-10-29
   sorl_thumbnail = throw "'sorl_thumbnail' has been renamed to/replaced by 'sorl-thumbnail'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 49494460ed92..e64c00c07de3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18872,8 +18872,6 @@ self: super: with self; {
 
   slh-dsa = callPackage ../development/python-modules/slh-dsa { };
 
-  slicedimage = callPackage ../development/python-modules/slicedimage { };
-
   slicer = callPackage ../development/python-modules/slicer { };
 
   slicerator = callPackage ../development/python-modules/slicerator { };
