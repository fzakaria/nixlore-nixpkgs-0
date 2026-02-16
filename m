From: "Lennart Oldenburg" <hello@lennartoldenburg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyrra: init at 0.9.3
Date: Mon, 16 Feb 2026 17:05:29 +0000
Message-ID: <491097.patch.8a0e94b09cd6@nixpkgs.nixlore.dev>
In-Reply-To: <491097@nixpkgs.nixlore.dev>
References: <491097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491097/commits/8a0e94b09cd68902e082089ad9a28cd41b7372c6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Matthias Loibl <mail@matthiasloibl.com>
Co-authored-by: Lennart Oldenburg <hello@lennartoldenburg.de>
Co-authored-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 8a69d72e6c2c9f518fc27b2eec0b3fff722c0d44)
---
 pkgs/by-name/py/pyrra/package.nix | 62 +++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/py/pyrra/package.nix

diff --git a/pkgs/by-name/py/pyrra/package.nix b/pkgs/by-name/py/pyrra/package.nix
new file mode 100644
index 000000000000..c51a47a16e3b
--- /dev/null
+++ b/pkgs/by-name/py/pyrra/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildGoModule,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "pyrra";
+  version = "0.9.3";
+
+  src = fetchFromGitHub {
+    owner = "pyrra-dev";
+    repo = "pyrra";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3eEnwS3nnDuIYfZCDUrWFeNmAHEGWtpxtSVoI+XIMVM=";
+  };
+
+  vendorHash = "sha256-E2/OrAC2Wkv7OYPjs9ROE1RL4UUXYTByJZRY1qZB3gE=";
+
+  ui = buildNpmPackage {
+    inherit (finalAttrs) version;
+
+    pname = "${finalAttrs.pname}-ui";
+    src = "${finalAttrs.src}/ui";
+
+    npmDepsHash = "sha256-1KSkYUIJy6uci+Cy2q4dXO2PGpnwKcXQmWaWmpjPneA=";
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/share/pyrra
+      mv build $out/share/pyrra/ui
+      runHook postInstall
+    '';
+  };
+
+  preBuild = ''
+    mkdir -p ui/build
+    cp -r ${finalAttrs.ui}/share/pyrra/ui/* ui/build
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--subpackage"
+      "ui"
+    ];
+  };
+
+  meta = {
+    mainProgram = "pyrra";
+    description = "Making SLOs with Prometheus manageable, accessible, and easy to use for everyone!";
+    homepage = "https://github.com/pyrra-dev/pyrra";
+    changelog = "https://github.com/pyrra-dev/pyrra/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      metalmatze
+      numbleroot
+    ];
+  };
+})
