From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildstream-plugins: run the test suite as a NixOS VM test
Date: Sun, 27 Sep 2026 23:36:00 +0000
Message-ID: <567698.patch.56eb121e1ec0@nixpkgs.nixlore.dev>
In-Reply-To: <567698@nixpkgs.nixlore.dev>
References: <567698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567698/commits/56eb121e1ec0d633dc9ef193a260078b9f505eff
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds nixosTests.buildstream-plugins and points passthru.tests.pytest at
it instead of a sandboxed derivation, so programs.fuse.enable gives real
/dev/fuse access and buildbox-casd's FUSE-based staging can run for real
instead of falling back to hardlink/copy.

Assisted-by: Claude <noreply@anthropic.com>
---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/buildstream-plugins.nix           | 86 +++++++++++++++++++
 .../buildstream-plugins/default.nix           | 21 +++--
 3 files changed, 103 insertions(+), 5 deletions(-)
 create mode 100644 nixos/tests/buildstream-plugins.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4e04d0703ac6..f1dc4270d3fb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -382,6 +382,7 @@ in
   buildbot = runTest ./buildbot.nix;
   buildkite-agents = runTest ./buildkite-agents.nix;
   buildstream = runTest ./buildstream.nix;
+  buildstream-plugins = runTest ./buildstream-plugins.nix;
   buildstream-plugins-community = runTest ./buildstream-plugins-community.nix;
   bulwark = runTest ./bulwark.nix;
   c2fmzq = runTest ./c2fmzq.nix;
diff --git a/nixos/tests/buildstream-plugins.nix b/nixos/tests/buildstream-plugins.nix
new file mode 100644
index 000000000000..15247aa25568
--- /dev/null
+++ b/nixos/tests/buildstream-plugins.nix
@@ -0,0 +1,86 @@
+{ pkgs, lib, ... }:
+let
+  bstPlugins = pkgs.python3Packages.buildstream-plugins;
+  buildstream = pkgs.python3Packages.toPythonModule (
+    pkgs.buildstream.override { enableBuildstreamPlugins = false; }
+  );
+
+  # These write into buildstream's installed test fixtures, which are
+  # read-only under /nix/store; tracked upstream at
+  # https://github.com/apache/buildstream/issues/2196.
+  disabledTestFiles = [
+    "tests/sources/cargo.py"
+    "tests/sources/docker.py"
+  ];
+
+  # Needs network access unavailable in the Nix build sandbox; only reachable
+  # here since FUSE support makes `HAVE_SANDBOX` true.
+  disabledTests = [
+    "build_checkout.py::test_fetch_build_checkout"
+    "fetch.py::test_fetch"
+    "fetch.py::test_fetch_cross_junction"
+    "mirror.py::test_mirror_fetch"
+    "mirror.py::test_mirror_fetch_upstream_absent"
+    "mirror.py::test_mirror_from_includes"
+    "mirror.py::test_mirror_track_upstream_present"
+    "mirror.py::test_mirror_track_upstream_absent"
+    "track.py::test_track"
+    "track.py::test_track_recurse"
+    "track.py::test_track_recurse_except"
+    "track.py::test_cross_junction"
+    "track.py::test_track_include"
+    "track.py::test_track_include_junction"
+    "track.py::test_track_junction_included"
+    "workspace.py::test_open"
+    "source_determinism.py::test_deterministic_source_umask"
+  ];
+
+  pytestFlags =
+    (map (path: "--ignore-glob=${path}") disabledTestFiles)
+    ++ (map (path: "--deselect=${path}") disabledTests);
+
+  pythonEnv = pkgs.python3.withPackages (
+    ps: with ps; [
+      buildstream
+      bstPlugins
+      pip
+      pytest
+      pytest-datafiles
+      pytest-env
+    ]
+  );
+in
+{
+  name = "buildstream-plugins";
+
+  meta.maintainers = with pkgs.lib.maintainers; [ shymega ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      # buildbox-casd finds `buildbox-fuse` on PATH and defaults to real
+      # FUSE-based staging, which needs `/dev/fuse` and a working mount
+      # path that the Nix build sandbox can't provide; that's why the
+      # plain derivation check has to force the hardlink/copy stager
+      # instead. Running here as a VM test instead exercises the real
+      # FUSE-backed path.
+      programs.fuse.enable = true;
+
+      environment.systemPackages = [
+        pythonEnv
+        pkgs.buildbox
+        pkgs.gitMinimal
+      ];
+    };
+
+  testScript = ''
+    machine.succeed("cp -r ${bstPlugins.src} /var/tmp/src && chmod -R u+w /var/tmp/src")
+    machine.succeed(
+        "cd /var/tmp/src && HOME=/root PATH=${pythonEnv}/bin:$PATH"
+        # The `pip` source plugin looks for a `pip`-capable Python by name
+        # (`python3`, `python3.12`, ...) on PATH; put `pythonEnv` first so it
+        # finds that instead of whatever unrelated Python is already there.
+        + " ${pythonEnv}/bin/pytest ${lib.concatStringsSep " " pytestFlags}"
+    )
+  '';
+}
diff --git a/pkgs/development/python-modules/buildstream-plugins/default.nix b/pkgs/development/python-modules/buildstream-plugins/default.nix
index b4255def998a..25f6d737538a 100644
--- a/pkgs/development/python-modules/buildstream-plugins/default.nix
+++ b/pkgs/development/python-modules/buildstream-plugins/default.nix
@@ -5,6 +5,7 @@
   gitUpdater,
   setuptools,
   cython,
+  nixosTests,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -24,14 +25,24 @@ buildPythonPackage (finalAttrs: {
     setuptools
   ];
 
-  # Do not run pyTest, causes infinite recursion as `buildstream-plugins`
-  # depends on `Buildstream`, and vice-versa for tests.
-  # May be fixable by skipping certain tests? TODO.
+  # `buildstream-plugins` is loaded by `buildstream` at runtime, so it
+  # will always have `buildstream` in its environment when imported; it
+  # is not declared as a `dependencies` entry here since `buildstream`
+  # bundles `buildstream-plugins` by default, which would otherwise
+  # cause infinite recursion between the two packages. Its test suite
+  # (which does need `buildstream` present, and needs real `/dev/fuse`
+  # access that the Nix build sandbox doesn't provide) is run as a NixOS
+  # VM test instead; see `passthru.tests.pytest`.
+  doCheck = false;
 
   pythonImportsCheck = [ "buildstream_plugins" ];
 
-  passthru.updateScript = gitUpdater {
-    ignoredVersions = "dev";
+  passthru = {
+    updateScript = gitUpdater {
+      ignoredVersions = "dev";
+    };
+
+    tests.pytest = nixosTests.buildstream-plugins;
   };
 
   meta = {
