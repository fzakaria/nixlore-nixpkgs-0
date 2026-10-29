From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Pacakges.pip: remove vendored packages
Date: Thu, 29 Oct 2026 13:34:59 +0000
Message-ID: <580509.patch.291b8401a6b0@nixpkgs.nixlore.dev>
In-Reply-To: <580509@nixpkgs.nixlore.dev>
References: <580509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580509/commits/291b8401a6b01f78ab356586827500abff529656
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pip has a mechanism to load system packages instead of the vendored
packages. Activate it and remove the packages from the source.

This makes updates to the dependecies faster, including security
updates. For example #576541 where we can rely on the packaged certifi
package providing the certificates from the system store.
---
 .../python-modules/pip/default.nix            | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index 8caa13d01f54..36c9bb6eadef 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -28,6 +28,26 @@
 
   # coupled downstream dependencies
   pip-tools,
+
+  # dependencies
+  cachecontrol,
+  certifi,
+  distlib,
+  distro,
+  idna,
+  msgpack,
+  packaging,
+  setuptools,
+  standard-pkg-resources,
+  platformdirs,
+  pygments,
+  pyproject-hooks,
+  requests,
+  resolvelib,
+  rich,
+  tomli,
+  truststore,
+  urllib3,
 }:
 
 let
@@ -50,8 +70,37 @@ let
       # Remove vendored Windows PE binaries
       # Note: These are unused but make the package unreproducible.
       find -type f -name '*.exe' -delete
+
+      find src/pip/_vendor -mindepth 1 -maxdepth 1 -type d -exec rm -r "{}" ";"
+      substituteInPlace src/pip/_vendor/__init__.py \
+        --replace-fail "DEBUNDLED = False" "DEBUNDLED = True"
+      substituteInPlace pyproject.toml \
+        --replace-fail '"src/pip/_vendor/**/*COPYING*",' "" \
+        --replace-fail '"src/pip/_vendor/**/*LICENSE*",' ""
     '';
 
+    dependencies = [
+      cachecontrol
+      certifi
+      distlib
+      distro
+      idna
+      msgpack
+      packaging
+      setuptools
+      standard-pkg-resources
+      platformdirs
+      pygments
+      pyproject-hooks
+      requests
+      resolvelib
+      rich
+      tomli
+      tomli-w
+      truststore
+      urllib3
+    ];
+
     nativeBuildInputs = [
       flit-core
       installShellFiles
