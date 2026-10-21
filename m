From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.msrplib: rename to python3-msrplib
Date: Wed, 21 Oct 2026 07:48:57 +0000
Message-ID: <576727.patch.639698613275@nixpkgs.nixlore.dev>
In-Reply-To: <576727@nixpkgs.nixlore.dev>
References: <576727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576727/commits/6396986132752f60b00a850d43fb4a0fa29224c4
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise:

```
> No package metadata was found for msrplib
> This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
> Use the normalized name for the derivation's pname and its attribute name in python3Packages.
> See https://packaging.python.org/en/latest/specifications/name-normalization/.
```
---
 pkgs/by-name/sy/sylkserver/package.nix        |  2 +-
 .../python-modules/msrplib/default.nix        | 41 -------------------
 .../python3-msrplib/default.nix               | 41 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 45 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/msrplib/default.nix
 create mode 100644 pkgs/development/python-modules/python3-msrplib/default.nix

diff --git a/pkgs/by-name/sy/sylkserver/package.nix b/pkgs/by-name/sy/sylkserver/package.nix
index 847cd5c83aab..39041cf92a89 100644
--- a/pkgs/by-name/sy/sylkserver/package.nix
+++ b/pkgs/by-name/sy/sylkserver/package.nix
@@ -29,9 +29,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     klein
     lxml
     lxml-html-clean
-    msrplib
     python3-eventlib
     python3-gnutls
+    python3-msrplib
     python3-sipsimple
     systemd-python
     wokkel
diff --git a/pkgs/development/python-modules/msrplib/default.nix b/pkgs/development/python-modules/msrplib/default.nix
deleted file mode 100644
index 8baa035a0a2e..000000000000
--- a/pkgs/development/python-modules/msrplib/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  unstableGitUpdater,
-}:
-
-buildPythonPackage {
-  pname = "msrplib";
-  version = "0.21.0-unstable-2026-07-09";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "AGProjects";
-    repo = "python3-msrplib";
-    # no tag pushed for version 0.21.1 release, and commit title is wrong
-    rev = "1b50e00b2b242be41287b3e3ae3ef02c5a7b96e6";
-    hash = "sha256-HmIuJl/H94GX0caT+uKriz8RMkpzuFgsPPyPhwo3kHM=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  # only test requires networking
-  doCheck = false;
-
-  pythonImportsCheck = [ "msrplib" ];
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "MSRP (RFC4975) client library";
-    homepage = "https://github.com/AGProjects/python3-msrplib";
-    license = lib.licenses.lgpl21Plus;
-    teams = [
-      lib.teams.ngi
-    ];
-  };
-}
diff --git a/pkgs/development/python-modules/python3-msrplib/default.nix b/pkgs/development/python-modules/python3-msrplib/default.nix
new file mode 100644
index 000000000000..9a50fdff86a6
--- /dev/null
+++ b/pkgs/development/python-modules/python3-msrplib/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  unstableGitUpdater,
+}:
+
+buildPythonPackage {
+  pname = "python3-msrplib";
+  version = "0.21.0-unstable-2026-07-09";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "python3-msrplib";
+    # no tag pushed for version 0.21.1 release, and commit title is wrong
+    rev = "1b50e00b2b242be41287b3e3ae3ef02c5a7b96e6";
+    hash = "sha256-HmIuJl/H94GX0caT+uKriz8RMkpzuFgsPPyPhwo3kHM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  # only test requires networking
+  doCheck = false;
+
+  pythonImportsCheck = [ "msrplib" ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "MSRP (RFC4975) client library";
+    homepage = "https://github.com/AGProjects/python3-msrplib";
+    license = lib.licenses.lgpl21Plus;
+    teams = [
+      lib.teams.ngi
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d47070fb7594..5dd979a50334 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -439,6 +439,7 @@ mapAliases {
   mpd2 = warnAlias "'mpd2' has been renamed to 'python-mpd2'" python-mpd2; # Added 2026-06-14
   mpire = throw "'mpire' has been removed because it is unused in Nixpkgs"; # Added 2026-06-22
   msldap-bad = throw "'msldap-bad' has been renamed to/replaced by 'badldap'"; # added 2025-11-06
+  msrplib = warnAlias "'msrplib' has been renamed to/replaced by 'python3-msrplib'" python3-msrplib; # added 2026-10-21
   mullvad-closest = throw "'mullvad-closest' has been removed as it was unmaintained. Consider using 'mullvad-compass' instead."; # Added 2026-01-13
   multi_key_dict = throw "'multi_key_dict' has been renamed to/replaced by 'multi-key-dict'"; # Converted to throw 2025-10-29
   mutag = throw "mutag has been removed because it is unmaintained since 2018"; # added 2025-05-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b00f3c5af404..0454b7925f68 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11397,8 +11397,6 @@ self: super: with self; {
 
   msrestazure = callPackage ../development/python-modules/msrestazure { };
 
-  msrplib = callPackage ../development/python-modules/msrplib { };
-
   mss = callPackage ../development/python-modules/mss { };
 
   msticpy = callPackage ../development/python-modules/msticpy { };
@@ -17397,6 +17395,8 @@ self: super: with self; {
 
   python3-gnutls = callPackage ../development/python-modules/python3-gnutls { };
 
+  python3-msrplib = callPackage ../development/python-modules/python3-msrplib { };
+
   python3-nmap = callPackage ../development/python-modules/python3-nmap { };
 
   python3-openid = callPackage ../development/python-modules/python3-openid { };
