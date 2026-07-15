From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bankjaneo-caprine: init at 2.61.24
Date: Wed, 15 Jul 2026 18:24:58 +0000
Message-ID: <542320.patch.cf74fd4dbec7@nixpkgs.nixlore.dev>
In-Reply-To: <542320@nixpkgs.nixlore.dev>
References: <542320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542320/commits/cf74fd4dbec70a53af7077047bea7a0dee8c9dcf
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the maintained bankjaneo fork separately from the unmaintained upstream Caprine package.

https://github.com/bankjaneo/caprine/releases/tag/v2.61.24

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/ba/bankjaneo-caprine/package.nix | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ba/bankjaneo-caprine/package.nix

diff --git a/pkgs/by-name/ba/bankjaneo-caprine/package.nix b/pkgs/by-name/ba/bankjaneo-caprine/package.nix
new file mode 100644
index 000000000000..eb17e054aeeb
--- /dev/null
+++ b/pkgs/by-name/ba/bankjaneo-caprine/package.nix
@@ -0,0 +1,63 @@
+{
+  caprine,
+  electron,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  lib,
+  nix-update-script,
+}:
+
+caprine.overrideAttrs (
+  finalAttrs: previousAttrs: {
+    pname = "bankjaneo-caprine";
+    version = "2.61.24";
+
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "bankjaneo";
+      repo = "caprine";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-7iqB+gLphQzc53tS57ubH5c0gp/rZ6S2p7QTZ9oUx5c=";
+    };
+
+    npmDepsHash = "sha256-n+GNKx1m7e7B+NHG5RSlWNzIiz98spoIqByUCj349I4=";
+    npmDeps = fetchNpmDeps {
+      inherit (finalAttrs) src patches;
+      name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+      hash = finalAttrs.npmDepsHash;
+    };
+
+    postBuild = ''
+      electron_dist="$(mktemp -d)"
+      cp -r ${electron.dist}/. "$electron_dist"
+      chmod -R u+w "$electron_dist"
+
+      npm exec electron-builder -- \
+        --dir \
+        -c.npmRebuild=true \
+        -c.asarUnpack="**/*.node" \
+        -c.electronDist="$electron_dist" \
+        -c.electronVersion=${electron.version} \
+        -c.mac.identity=null
+    '';
+
+    passthru = (previousAttrs.passthru or { }) // {
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--use-github-releases"
+          "--version-regex"
+          "^v([0-9]+\\.[0-9]+\\.[0-9]+)$"
+        ];
+      };
+    };
+
+    meta = previousAttrs.meta // {
+      changelog = "https://github.com/bankjaneo/caprine/releases/tag/v${finalAttrs.version}";
+      description = "Fork of Caprine adapted to Facebook's current Messenger interface";
+      homepage = "https://github.com/bankjaneo/caprine";
+      maintainers = with lib.maintainers; [ tyceherrman ];
+      mainProgram = "caprine";
+    };
+  }
+)
