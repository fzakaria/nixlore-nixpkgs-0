From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] buzz-backend-kubernetes: init at 0.5.28
Date: Mon, 05 Oct 2026 15:36:55 +0000
Message-ID: <570552.patch.7b162f537666@nixpkgs.nixlore.dev>
In-Reply-To: <570552@nixpkgs.nixlore.dev>
References: <570552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570552/commits/7b162f5376669042340df3dc1dc4fcb745bea382
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../bu/buzz-backend-kubernetes/package.nix    | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/bu/buzz-backend-kubernetes/package.nix

diff --git a/pkgs/by-name/bu/buzz-backend-kubernetes/package.nix b/pkgs/by-name/bu/buzz-backend-kubernetes/package.nix
new file mode 100644
index 000000000000..c7429d4e0e49
--- /dev/null
+++ b/pkgs/by-name/bu/buzz-backend-kubernetes/package.nix
@@ -0,0 +1,50 @@
+{
+  buzz-cli,
+  lib,
+  jq,
+  runCommand,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "buzz-backend-kubernetes";
+  # Shares the Buzz workspace source and Cargo lockfile with buzz-cli.
+  inherit (buzz-cli)
+    version
+    src
+    cargoHash
+    preBuild
+    postPatch
+    ;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  cargoBuildFlags = [ "--package=buzz-backend-kubernetes" ];
+  cargoTestFlags = [ "--package=buzz-backend-kubernetes" ];
+
+  # `info` is the one request that needs no cluster: Buzz asks it for the
+  # provider's protocol version and configuration form.
+  passthru.tests.info =
+    runCommand "buzz-backend-kubernetes-info"
+      {
+        nativeBuildInputs = [
+          finalAttrs.finalPackage
+          jq
+        ];
+      }
+      ''
+        echo '{"op":"info"}' | buzz-backend-kubernetes > reply.json
+        jq -e '.ok and (.config_schema.properties.namespace | type == "object")' reply.json
+        touch $out
+      '';
+
+  meta = {
+    description = "Provider that runs Buzz remote agents as Kubernetes pods";
+    homepage = "https://github.com/block/buzz";
+    license = lib.licenses.asl20;
+    mainProgram = "buzz-backend-kubernetes";
+    maintainers = with lib.maintainers; [ kleinbem ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
