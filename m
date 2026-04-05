From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/podman: remove runc from the default extraRuntimes
Date: Sun, 05 Apr 2026 03:50:08 +0000
Message-ID: <506856.patch.5dac5d6fbcb8@nixpkgs.nixlore.dev>
In-Reply-To: <506856@nixpkgs.nixlore.dev>
References: <506856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506856/commits/5dac5d6fbcb82c7c3347f5b694a80df922b7e0c0
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 .../modules/virtualisation/podman/default.nix |  3 +-
 nixos/tests/podman/default.nix                | 59 +++++--------------
 3 files changed, 18 insertions(+), 46 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index afa29e9a8f53..b5357101c7f4 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -18,6 +18,8 @@
 
 - The `boot.loader.refind` module and the `refind` package have been removed because upstream rEFInd was unmaintained.
 
+- `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
+
 - [](#opt-services.mealie.settings) has a proper type now:
   - Booleans are coerced to `"true"` and `"false"` instead of `"1"` and `""`.
   - Values other than booleans, ints, strings, paths or packages will be rejected.
diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index 5d8324dd5f34..ef37f193c222 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -122,8 +122,7 @@ in
     extraRuntimes = mkOption {
       type = with types; listOf package;
       # keep the default in sync with the podman package
-      default = lib.optionals pkgs.stdenv.hostPlatform.isLinux [ pkgs.runc ];
-      defaultText = lib.literalExpression "lib.optionals pkgs.stdenv.hostPlatform.isLinux [ pkgs.runc ]";
+      default = [ ];
       example = lib.literalExpression ''
         [
           pkgs.gvisor
diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 6000318c6e0f..4ac27251f2a3 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -32,11 +32,11 @@ import ../make-test-python.nix (
           boot.supportedFilesystems = [ "zfs" ];
           networking.hostId = "00000000";
         };
-      rootful_norunc =
+      rootful_runc =
         { pkgs, ... }:
         {
           virtualisation.podman.enable = true;
-          virtualisation.podman.extraRuntimes = [ ];
+          virtualisation.podman.extraRuntimes = [ pkgs.runc ];
         };
       rootless =
         { pkgs, ... }:
@@ -87,21 +87,12 @@ import ../make-test-python.nix (
 
 
       rootful.wait_for_unit("sockets.target")
-      rootful_norunc.wait_for_unit("sockets.target")
+      rootful_runc.wait_for_unit("sockets.target")
       rootless.wait_for_unit("sockets.target")
       docker.wait_for_unit("sockets.target")
       docker_compat.wait_for_unit("sockets.target")
       start_all()
 
-      with subtest("Run container as root with runc"):
-          rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
-          rootful.succeed(
-              "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
-          )
-          rootful.succeed("podman ps | grep sleeping")
-          rootful.succeed("podman stop sleeping")
-          rootful.succeed("podman rm sleeping")
-
       with subtest("Run container as root with crun"):
           rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
           rootful.succeed(
@@ -120,47 +111,27 @@ import ../make-test-python.nix (
           rootful.succeed("podman stop sleeping")
           rootful.succeed("podman rm sleeping")
 
-      # now without installed runc
-      with subtest("Run runc-less container as root with runc"):
-          rootful_norunc.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
-          rootful_norunc.fail(
-              "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
-          )
-
-      with subtest("Run runc-less container as root with crun"):
-          rootful_norunc.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
-          rootful_norunc.succeed(
-              "podman run --runtime=crun -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+      with subtest("runc is not available by default"):
+          rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+          out = rootful.fail(
+              "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10 2>&1"
           )
-          rootful_norunc.succeed("podman ps | grep sleeping")
-          rootful_norunc.succeed("podman stop sleeping")
-          rootful_norunc.succeed("podman rm sleeping")
+          assert "requested OCI runtime runc is not available" in out, out
 
-      with subtest("Run runc-less container as root with the default backend"):
-          rootful_norunc.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
-          rootful_norunc.succeed(
-              "podman run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
+      with subtest("Run container as root with runc"):
+          rootful_runc.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+          rootful_runc.succeed(
+              "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
           )
-          rootful_norunc.succeed("podman ps | grep sleeping")
-          rootful_norunc.succeed("podman stop sleeping")
-          rootful_norunc.succeed("podman rm sleeping")
+          rootful_runc.succeed("podman ps | grep sleeping")
+          rootful_runc.succeed("podman stop sleeping")
+          rootful_runc.succeed("podman rm sleeping")
 
       # start systemd session for rootless
       rootless.succeed("loginctl enable-linger alice")
       rootless.succeed(su_cmd("whoami"))
       rootless.sleep(1)
 
-      with subtest("Run container rootless with runc"):
-          rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
-          rootless.succeed(
-              su_cmd(
-                  "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10"
-              )
-          )
-          rootless.succeed(su_cmd("podman ps | grep sleeping"))
-          rootless.succeed(su_cmd("podman stop sleeping"))
-          rootless.succeed(su_cmd("podman rm sleeping"))
-
       with subtest("Run container rootless with crun"):
           rootless.succeed(su_cmd("tar cv --files-from /dev/null | podman import - scratchimg"))
           rootless.succeed(
