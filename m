From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gnuetzi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.gitlab.runner: add garbage collection to daemon
Date: Tue, 27 Jan 2026 12:09:15 +0000
Message-ID: <484371.patch.ede03b9dcfc4@nixpkgs.nixlore.dev>
In-Reply-To: <484371@nixpkgs.nixlore.dev>
References: <484371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484371/commits/ede03b9dcfc464f11c969ec904fb704edbf2ea47
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gitlab/runner/podman-runner/default.nix   | 42 ++++++++++++-------
 1 file changed, 26 insertions(+), 16 deletions(-)

diff --git a/nixos/tests/gitlab/runner/podman-runner/default.nix b/nixos/tests/gitlab/runner/podman-runner/default.nix
index 0bdccfaeed3a..885f0d191ae2 100644
--- a/nixos/tests/gitlab/runner/podman-runner/default.nix
+++ b/nixos/tests/gitlab/runner/podman-runner/default.nix
@@ -104,31 +104,41 @@ let
         + "/docker.nix"
       );
 
-  nixImageBase = pkgs.callPackage nixImageBaseFn {
-    name = "local/nix-base";
-    tag = "latest";
+  nixImageBase =
+    nixConf:
+    pkgs.callPackage nixImageBaseFn {
+      name = "local/nix-base";
+      tag = "latest";
 
-    bundleNixpkgs = false;
-    maxLayers = 2;
+      bundleNixpkgs = false;
+      maxLayers = 2;
 
-    # You can add here a user with uid,gid,uname,gname etc.
-    # We are using root.
+      # You can add here a user with uid,gid,uname,gname etc.
+      # We are using root.
 
-    extraPkgs = nixStorePkgs;
+      extraPkgs = nixStorePkgs;
 
-    nixConf = {
-      cores = "0";
-      experimental-features = [
-        "nix-command"
-        "flakes"
-      ];
+      nixConf = {
+        cores = "0";
+        experimental-features = [
+          "nix-command"
+          "flakes"
+        ];
+      }
+      // nixConf;
     };
-  };
 
   # This is the daemon image which provides the store
   # as volumes.
   nixDaemonImage = pkgs.dockerTools.buildLayeredImage {
-    fromImage = nixImageBase;
+    fromImage = nixImageBase {
+      min-free = "1G"; # Triggers garbage collection.
+      max-free = "10G"; # Stops garbage collection at 10G free space.
+
+      # Reduce disk usage by discarding old derivations/outputs
+      keep-derivations = false;
+      keep-outputs = false;
+    };
     name = "local/nix-daemon";
     tag = "latest";
 
