From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/podman: add rootless docker cli subtest
Date: Sat, 21 Nov 2026 15:36:02 +0000
Message-ID: <591360.patch.ca5e8fdd8de8@nixpkgs.nixlore.dev>
In-Reply-To: <591360@nixpkgs.nixlore.dev>
References: <591360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591360/commits/ca5e8fdd8de8678030a28ccbbc2be5f7393d7b84
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/podman/default.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 30dd2c7a6564..38fe3ab7dd8d 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -61,6 +61,7 @@ in
         users.users.alice = {
           isNormalUser = true;
           extraGroups = [ "podman" ];
+          uid = 1000;
         };
 
         users.users.mallory = {
@@ -194,6 +195,26 @@ in
         docker.succeed("docker stop sleeping")
         docker.succeed("docker rm sleeping")
 
+    with subtest("Run rootless container via docker cli"):
+        docker.succeed("loginctl enable-linger alice")
+        docker.wait_for_unit("user@1000.service")
+        docker.wait_for_unit("podman.socket", "alice")
+
+        def rootless_cmd(cmd: str) -> str:
+            return docker.succeed(su_cmd(
+                f"export DOCKER_HOST=unix:///run/user/1000/podman/podman.sock; {cmd}"
+            ))
+
+        rootless_cmd("docker version")
+        rootless_cmd("tar cv --files-from /dev/null | docker import - scratchimg")
+        rootless_cmd(
+          "docker run -d --name=sleeping -v /nix/store:/nix/store scratchimg ${lib.getExe pkgs.catatonit} -P"
+        )
+        rootless_cmd("docker ps | grep sleeping")
+        rootless_cmd("podman ps | grep sleeping")
+        rootless_cmd("docker stop sleeping")
+        rootless_cmd("docker rm sleeping")
+
     with subtest("A podman non-member can not use the docker cli"):
         docker.fail(su_cmd("docker version", user="mallory"))
 
