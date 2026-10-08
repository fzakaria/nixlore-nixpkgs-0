From: "Sascha Grunert" <sgrunert@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: report why the default OCI runtime failed to initialize
Date: Thu, 08 Oct 2026 11:34:31 +0000
Message-ID: <571688.patch.48a795ea3dfb@nixpkgs.nixlore.dev>
In-Reply-To: <571688@nixpkgs.nixlore.dev>
References: <571688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571688/commits/48a795ea3dfbd179bd5fc1fa8c1c698d29feb2e4
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libpod logs OCI runtime initialization errors only at debug level and
then fails with a misleading `default OCI runtime "crun" not found`,
even if crun exists but, for example, the runtime tmp dir below a
non-writable $XDG_RUNTIME_DIR could not be created. Backport the
upstream fix, together with the store shutdown fix for this error path,
and cover it in the NixOS test.

Signed-off-by: Sascha Grunert <sgrunert@redhat.com>
---
 nixos/tests/podman/default.nix     |  9 +++++++++
 pkgs/by-name/po/podman/package.nix | 14 ++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 6000318c6e0f..13ededeaa058 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -183,6 +183,15 @@ import ../make-test-python.nix (
           rootless.succeed(su_cmd("podman stop sleeping"))
           rootless.succeed(su_cmd("podman rm sleeping"))
 
+      with subtest("Report why the default OCI runtime failed to initialize"):
+          out = rootless.fail(
+              su_cmd(
+                  "rt=$(mktemp -d) && mkdir -p $rt/libpod/tmp && chmod 555 $rt/libpod/tmp && HOME=$(mktemp -d) XDG_RUNTIME_DIR=$rt podman info 2>&1"
+              )
+          )
+          assert 'default OCI runtime "crun" failed to initialize' in out, out
+          assert "exits: permission denied" in out, out
+
       with subtest("rootlessport"):
           rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
           rootless.succeed(
diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 8cf9df059f3e..28b05e1c6557 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -67,6 +67,20 @@ buildGoModule (finalAttrs: {
       url = "https://github.com/podman-container-tools/podman/commit/7cef788844bdaae01ca672a55698d40428644eb4.patch";
       hash = "sha256-CAECXYRFyOF4aIc9qIZQceiz5vE/gFGyitjPI48IhYU=";
     })
+
+    # backports from upstream main, drop once included in a release
+    # shut down the store when the runtime fails to initialize
+    (fetchpatch {
+      url = "https://github.com/podman-container-tools/podman/commit/aa6acd8a438fb57e0af675c98f498c1f42f370d4.patch";
+      hash = "sha256-xle+RTcj7BpUiiZd84axr10w5QFyPsJBs73sxz6CgXE=";
+    })
+    # report why the default OCI runtime failed to initialize instead of
+    # claiming it was not found, e.g. when $XDG_RUNTIME_DIR is not writable
+    (fetchpatch {
+      url = "https://github.com/podman-container-tools/podman/commit/ac190fad1887b1f655c0e8abcbe00da23e9d494d.patch";
+      includes = [ "libpod/*" ];
+      hash = "sha256-Ia2f3fChSBYfWCP4DuXji+bAWChqGr7SkpsceLfVv5I=";
+    })
   ];
 
   vendorHash = null;
