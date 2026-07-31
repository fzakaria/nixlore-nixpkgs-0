From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyembroidery: remove
Date: Fri, 31 Jul 2026 13:04:18 +0000
Message-ID: <547750.patch.34075fd781cf@nixpkgs.nixlore.dev>
In-Reply-To: <547750@nixpkgs.nixlore.dev>
References: <547750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547750/commits/34075fd781cf276b14fb4ac4c8eb91045a88a3a0
X-GitHub-Login: tropf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyembroidery was only used for inkstitch. There, pyembroidery has now
been replaced by pystitch, rendering pyembroidery without use.

The pyembroidery in nixpkgs linked to a downstream fork from the
inkstitch project, which does not exist in this form anymore. The link
to the old repo now redirects to the new pystitch.

Upstream pyembroidery still exists at
https://github.com/EmbroidePy/pyembroidery, but was never used by
nixpkgs anyways.
---
 .../python-modules/pyembroidery/default.nix   | 54 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyembroidery/default.nix

diff --git a/pkgs/development/python-modules/pyembroidery/default.nix b/pkgs/development/python-modules/pyembroidery/default.nix
deleted file mode 100644
index d0375efccce9..000000000000
--- a/pkgs/development/python-modules/pyembroidery/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  setuptools,
-  pytestCheckHook,
-}:
-let
-  pname = "pyembroidery";
-
-  # Mysteriously, the latest version published on PyPI has the version of 1.5.1,
-  # but the latest GitHub version stopped at 1.2.39. Further more Ink/Stitch requires the .exceptions
-  # module which is absent from the PyPI release.
-  # I guess this is *technically* the correct version name, but... yikes.
-  version = "1.5.1-unstable-2024-06-26";
-in
-buildPythonPackage {
-  inherit pname version;
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "inkstitch";
-    repo = "pyembroidery";
-    rev = "b603b8d2b2bf91b5b0823a8a619562de5fd756e7";
-    hash = "sha256-cnWQ/ZScdXTFMLHdceyCLjgEkcwv3KuZHwXWlsYCcBA=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  pythonImportsCheck = [
-    "pyembroidery"
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  # Failed assertions.
-  # See https://github.com/inkstitch/pyembroidery/issues/108
-  disabledTests = [
-    "test_generic_write_gcode"
-    "test_jef_trims_commands"
-  ];
-
-  meta = {
-    description = "Python library for the reading and writing of embroidery files";
-    homepage = "https://github.com/inkstitch/pyembroidery";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pluiedev ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index cdab03f93b2a..c3ea122cd81e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -480,6 +480,7 @@ mapAliases {
   pydns = throw "'pydns' has been renamed to/replaced by 'py3dns'"; # Converted to throw 2025-10-29
   pyechonest = throw "pyechonest was removed because it was broken and unmaintained"; # added 2025-08-26
   pyeiscp = throw "'pyeiscp' was removed because it was an unmaintained leaf package."; # added 2026-01-22
+  pyembroidery = throw "'pyembroidery' was removed because the only consumer Ink/Stitch switched to 'pystitch'"; # added 2026-09-19
   pyezviz = throw "pyeziz has been removed in favor of pyevizapi, where development continues"; # added 2025-06-11
   pyfantom = throw "pyfantom has been removed because it does not work with python3 and has not been updated for 12 years"; # added 2025-03-25
   pyflick = throw "pyflick was removed because Flick Electric no longer exists"; # added 2025-12-03
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8074e264217..bf297186706a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14479,8 +14479,6 @@ self: super: with self; {
 
   pyelftools = callPackage ../development/python-modules/pyelftools { };
 
-  pyembroidery = callPackage ../development/python-modules/pyembroidery { };
-
   pyemby = callPackage ../development/python-modules/pyemby { };
 
   pyemd = callPackage ../development/python-modules/pyemd { };
