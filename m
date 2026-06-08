From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.buildPythonPackage: Add enableDefaultUpdateScript option
Date: Mon, 08 Jun 2026 17:46:48 +0000
Message-ID: <529606.patch.4b13a13fd8cc@nixpkgs.nixlore.dev>
In-Reply-To: <529606@nixpkgs.nixlore.dev>
References: <529606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529606/commits/4b13a13fd8cce394bff743565b6d53c9807328f5
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main motivation for this change is to prepare for a future commit.
At the moment, the python3Packages.libvirt package has an update script,
but that update script should never be run. Instead, the libvirt
package’s update script should be run. The libvirt package’s update
script updates the libvirt package, the python3Packages.libvirt package
and the perlPackages.SysVirt package. The python3Packages.libvirt
package’s update script only updates the python3Packages.libvirt
package. Only updating the python3Packages.libvirt package is not ideal.
It’s better to update all three packages of those packages at the same
time. The future commit will set python3Packages.libvirt.enableDefaultUpdateScript
to false.
---
 doc/languages-frameworks/python.section.md               | 9 +++++++++
 .../interpreters/python/mk-python-derivation.nix         | 7 ++++++-
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 957037b95f4f..8c91e396fc5b 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -166,6 +166,15 @@ following are specific to `buildPythonPackage`:
 * `disabled ? false`: If `true`, package is not built for the particular Python
   interpreter version.
 * `dontWrapPythonPrograms ? false`: Skip wrapping of Python programs.
+* `enableDefaultUpdateScript ? true`: If `true`, the package will automatically
+  be given a `passthru.updateScript` attribute (see [the “Automatic package
+  updates” section of
+  `pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates)).
+  You can explicitly set `passthru.updateScript` in order to replace the
+  default update script with a custom one. If `false`, the package will not
+  automatically be given any sort of update script. Set
+  `enableDefaultUpdateScript` to `false` if you want the package to have no
+  update script at all.
 * `permitUserSite ? false`: Skip setting the `PYTHONNOUSERSITE` environment
   variable in wrapped programs.
 * `pyproject`: Whether the pyproject format should be used. As all other formats
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index bc44a7de7178..406cfa6922d5 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -190,6 +190,9 @@ lib.extendMkDerivation {
       # "other" : Provide your own buildPhase and installPhase.
       format ? null,
 
+      # Whether or not a default update script will automatically be added.
+      enableDefaultUpdateScript ? true,
+
       meta ? { },
 
       doCheck ? true,
@@ -417,7 +420,6 @@ lib.extendMkDerivation {
           dependencies
           optional-dependencies
           ;
-        updateScript = nix-update-script { };
         # __stdenvPythonCompat[Pos] attributes are here for overrideStdenvCompat in `python-packages-base.nix` to work.
         # They are internal and subject to changes.
         # TODO(@ShamrockLee): Remove when overrideStdenvCompat gets removed.
@@ -425,6 +427,9 @@ lib.extendMkDerivation {
         ${if attrs ? stdenv then "__stdenvPythonCompatPos" else null} =
           builtins.unsafeGetAttrPos "stdenv" attrs;
       }
+      // optionalAttrs enableDefaultUpdateScript {
+        updateScript = nix-update-script { };
+      }
       // attrs.passthru or { };
 
       meta = {
