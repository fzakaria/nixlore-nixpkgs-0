From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildstream-plugins-community: run the test suite as a NixOS VM test
Date: Sat, 10 Oct 2026 18:08:51 +0000
Message-ID: <572565.patch.544d20e9305d@nixpkgs.nixlore.dev>
In-Reply-To: <572565@nixpkgs.nixlore.dev>
References: <572565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572565/commits/544d20e9305d960aeb89979cff483b601bf4a2be
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream pytest suite needs `buildstream` present (including its
shared source-plugin test helpers and templated repo-kind tests) and
needs buildbox-casd's real FUSE-based staging, which needs `/dev/fuse`
and a working mount path that the Nix build sandbox doesn't provide.

Add nixosTests.buildstream-plugins-community and point
passthru.tests.pytest at it instead: programs.fuse.enable gives real
/dev/fuse access, so the suite exercises the actual FUSE-backed
staging path. `buildstream`'s own `bst` entry point bakes its
dependencies' site-packages directories into that script rather than
exposing them under its own site-packages directory, so
`toPythonModule` is used to pull `buildstream` and its dependencies
into a shared environment that `pytest` can import from.

Deselect the handful of tests that reach out to gitlab.com for real
network fetches (bazel/bazel_file manifest downloads, the git-lfs test
repo), since network access isn't available in the test VM either.

Pass `tests` as an explicit path to pytest: buildstream's
sourcetests_collection_hook only pulls in the shared repo-kind tests
from buildstream._testing._sourcetests when no test path is given on
the command line, and those shared tests fail with a stray
PermissionError (pytest-datafiles copies their fixtures from
buildstream's read-only Nix store package data). Giving an explicit
path avoids collecting them at all, rather than deselecting them
individually.

Assisted-by: Claude <noreply@anthropic.com>
(cherry picked from commit 5c51708c8c961d5ccdd3f7301eb54f4726c04ce7)
---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/buildstream-plugins-community.nix | 56 +++++++++++++++++++
 .../buildstream-plugins-community/default.nix |  7 ++-
 3 files changed, 63 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/buildstream-plugins-community.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3cd423c9c663..4c2688ea747b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -320,6 +320,7 @@ in
   budgie = runTest ./budgie.nix;
   buildbot = runTest ./buildbot.nix;
   buildkite-agents = runTest ./buildkite-agents.nix;
+  buildstream-plugins-community = runTest ./buildstream-plugins-community.nix;
   c2fmzq = runTest ./c2fmzq.nix;
   caddy = runTest ./caddy.nix;
   cadvisor = runTestOn [ "x86_64-linux" ] ./cadvisor.nix;
diff --git a/nixos/tests/buildstream-plugins-community.nix b/nixos/tests/buildstream-plugins-community.nix
new file mode 100644
index 000000000000..eb7b301f415f
--- /dev/null
+++ b/nixos/tests/buildstream-plugins-community.nix
@@ -0,0 +1,56 @@
+{
+  pkgs,
+  lib,
+  ...
+}:
+let
+  bstPluginsCommunity = pkgs.python3Packages.buildstream-plugins-community;
+
+  deselectedTests = [
+    # These reach out to gitlab.com to download real files (bazel manifest
+    # fetches, git-lfs test repo), which isn't possible in this VM either.
+    "tests/sources/bazel.py::test_basic"
+    "tests/sources/bazel.py::test_multi_url"
+    "tests/sources/bazel_file.py::test_basic"
+    "tests/sources/bazel_file.py::test_multi_url"
+    "tests/sources/git_tag.py::test_gitlfs"
+    "tests/sources/git_tag.py::test_gitlfs_off"
+    "tests/sources/git_tag.py::test_gitlfs_notset"
+  ];
+
+  pythonEnv = pkgs.python3.withPackages (
+    ps: with ps; [
+      (ps.toPythonModule pkgs.buildstream)
+      bstPluginsCommunity
+      pytest
+      pytest-datafiles
+      pytest-env
+      pytest-xdist
+      pyftpdlib
+    ]
+  );
+in
+{
+  name = "buildstream-plugins-community";
+
+  meta.maintainers = with pkgs.lib.maintainers; [ shymega ];
+
+  nodes.machine = { pkgs, ... }: {
+    programs.fuse.enable = true;
+
+    environment.systemPackages = [
+      pythonEnv
+      pkgs.buildbox
+      pkgs.gitMinimal
+      pkgs.ostree
+    ];
+  };
+
+  testScript = ''
+    machine.succeed("cp -r ${bstPluginsCommunity.src} /tmp/src && chmod -R u+w /tmp/src")
+    machine.succeed(
+        "cd /tmp/src && HOME=/root ${pythonEnv}/bin/pytest tests"
+        + " ${lib.concatStringsSep " " (map (t: "--deselect=${t}") deselectedTests)}"
+    )
+  '';
+}
diff --git a/pkgs/development/python-modules/buildstream-plugins-community/default.nix b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
index ea6559fa06ca..9264e37259e4 100644
--- a/pkgs/development/python-modules/buildstream-plugins-community/default.nix
+++ b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitLab,
   gitUpdater,
+  nixosTests,
   setuptools,
   setuptools-scm,
   # Optional plugin dependencies, matching upstream's pyproject.toml extras.
@@ -44,7 +45,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "buildstream_plugins_community" ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru = {
+    updateScript = gitUpdater { };
+
+    tests.pytest = nixosTests.buildstream-plugins-community;
+  };
 
   meta = {
     changelog = "https://gitlab.com/BuildStream/buildstream-plugins-community/-/blob/${finalAttrs.src.tag}/NEWS";
