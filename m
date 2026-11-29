From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pip: add missing vendored submodules
Date: Sun, 29 Nov 2026 21:46:34 +0000
Message-ID: <595243.patch.01823a174afb@nixpkgs.nixlore.dev>
In-Reply-To: <595243@nixpkgs.nixlore.dev>
References: <595243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595243/commits/01823a174afba1e1935db41dbda62d459309ed24
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each submodule that is used also needs to be put through the vendored
machinery. If it doesn't it can create problems.

For example pip-tools failed because it asserts
```
assert isinstance(resolver_result, Result)
```
where Result was from a devendored submodule accessed through
pip._vendor, but not handled by vendored.
Result was <class 'pip._vendor.resolvelib.resolvers.abstract.Result'>
and resolver_result had as type <class 'resolvelib.resolvers.abstract.Result'>
---
 pkgs/development/python-modules/pip/default.nix       |  4 ++++
 .../development/python-modules/pip/vendor-fixes.patch | 11 +++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/python-modules/pip/vendor-fixes.patch

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index fccf1d9fe035..b56ca0397c59 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -66,6 +66,10 @@ let
       hash = "sha256-iH5O1kneYzoHpzbfgrJc/8gVr57CNX3/xpwel4ueNqE=";
     };
 
+    patches = [
+      ./vendor-fixes.patch
+    ];
+
     postPatch = ''
       # Remove vendored Windows PE binaries
       # Note: These are unused but make the package unreproducible.
diff --git a/pkgs/development/python-modules/pip/vendor-fixes.patch b/pkgs/development/python-modules/pip/vendor-fixes.patch
new file mode 100644
index 000000000000..7719863a3d32
--- /dev/null
+++ b/pkgs/development/python-modules/pip/vendor-fixes.patch
@@ -0,0 +1,11 @@
+--- a/src/pip/_vendor/__init__.py
++++ b/src/pip/_vendor/__init__.py
+@@ -102,6 +102,8 @@ if DEBUNDLED:
+     vendored("requests.packages.urllib3.util.timeout")
+     vendored("requests.packages.urllib3.util.url")
+     vendored("resolvelib")
++    vendored("resolvelib.resolvers")
++    vendored("resolvelib.resolvers.abstract")
+     vendored("rich")
+     vendored("rich.console")
+     vendored("rich.highlighter")
