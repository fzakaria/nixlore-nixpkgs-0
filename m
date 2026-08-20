From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] garm: init at 0.2.1
Date: Thu, 20 Aug 2026 14:05:52 +0000
Message-ID: <554709.patch.8be4850c8612@nixpkgs.nixlore.dev>
In-Reply-To: <554709@nixpkgs.nixlore.dev>
References: <554709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554709/commits/8be4850c861275c04eb21c4d8dd19ba5d4a24e13
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/ga/garm/package.nix | 83 ++++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/ga/garm/package.nix

diff --git a/pkgs/by-name/ga/garm/package.nix b/pkgs/by-name/ga/garm/package.nix
new file mode 100644
index 000000000000..832bb69da1d4
--- /dev/null
+++ b/pkgs/by-name/ga/garm/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildGoModule,
+  buildNpmPackage,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  npm-lockfile-fix,
+  stdenv,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "garm";
+  version = "0.2.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cloudbase";
+    repo = "garm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UAyS01NrvmTHWo603ICbsyxHpqWyLqPf8kppVrtwQPI=";
+    # Add missing hashes to the lockfile, required by fetchNpmDeps.
+    postFetch = ''
+      ${lib.getExe npm-lockfile-fix} $out/webapp/package-lock.json
+    '';
+  };
+
+  vendorHash = null;
+
+  subPackages = [
+    "cmd/garm"
+    "cmd/garm-cli"
+  ];
+
+  postPatch = ''
+    cp -r ${finalAttrs.passthru.webapp}/. webapp/assets/
+  '';
+
+  ldflags = [
+    "-s"
+    "-X github.com/cloudbase/garm/util/appdefaults.Version=v${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    export HOME=$(mktemp -d)
+    for shell in bash fish zsh; do
+      $out/bin/garm-cli completion $shell > "garm-cli.$shell"
+    done
+    installShellCompletion --cmd garm-cli garm-cli.{bash,fish,zsh}
+  '';
+
+  passthru = {
+    webapp = buildNpmPackage {
+      pname = "garm-webapp";
+      inherit (finalAttrs) version;
+      src = "${finalAttrs.src}/webapp";
+      npmDepsHash = "sha256-tWMkfK4k+kOv0OEyxNkxNln08fXEyQdNmpetKm55wFE=";
+      installPhase = ''
+        runHook preInstall
+        cp -r build $out
+        runHook postInstall
+      '';
+    };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "webapp"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Multi-cloud, auto-scaling manager for GitHub Actions & Gitea self-hosted runners with pluggable providers";
+    homepage = "https://github.com/cloudbase/garm";
+    changelog = "https://github.com/cloudbase/garm/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ katexochen ];
+    mainProgram = "garm";
+  };
+})
