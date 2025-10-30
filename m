From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garage-webui: init at 1.1.0
Date: Thu, 30 Oct 2025 18:00:23 +0000
Message-ID: <457053.patch.370fcc52add3@nixpkgs.nixlore.dev>
In-Reply-To: <457053@nixpkgs.nixlore.dev>
References: <457053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457053/commits/370fcc52add3796adf76c4859920252b77d6e03d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 13568e4c6477caa5faa35b957f90aa92d242a177)
---
 pkgs/by-name/ga/garage-webui/package.nix | 74 ++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/ga/garage-webui/package.nix

diff --git a/pkgs/by-name/ga/garage-webui/package.nix b/pkgs/by-name/ga/garage-webui/package.nix
new file mode 100644
index 000000000000..ab70c5406b93
--- /dev/null
+++ b/pkgs/by-name/ga/garage-webui/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildGoModule,
+  nodejs,
+  pnpm_9,
+  nix-update-script,
+}:
+let
+  pnpm = pnpm_9;
+in
+buildGoModule (finalAttrs: {
+  pname = "garage-webui";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "khairul169";
+    repo = "garage-webui";
+    tag = finalAttrs.version;
+    hash = "sha256-bqUAhZBSQkWZ1QsgPslEUDwt8NOg25Os0NGlPoyjPL4=";
+  };
+
+  frontend = stdenv.mkDerivation (finalAttrs': {
+    pname = "${finalAttrs.pname}-frontend";
+    inherit (finalAttrs) version src;
+
+    nativeBuildInputs = [
+      nodejs
+      pnpm.configHook
+    ];
+
+    pnpmDeps = pnpm.fetchDeps {
+      inherit (finalAttrs') pname version src;
+      fetcherVersion = 2;
+      hash = "sha256-8eQhR/fuDFNL8W529Ev7piCaseVaFahgZJQk3AJA3ng=";
+    };
+
+    buildPhase = ''
+      runHook preBuild
+      pnpm run build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp -r dist $out/
+      runHook postInstall
+    '';
+  });
+
+  preBuild = ''
+    cp -r ${finalAttrs.frontend} ./ui/dist
+  '';
+
+  modRoot = "./backend";
+  tags = [ "prod" ];
+  env.CGO_ENABLED = 0;
+  vendorHash = "sha256-7z6r6w/SbBlYYHMxm11xFl/QEYZc2KebnOJZRgYRUYk=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Simple admin web UI for Garage";
+    homepage = "https://github.com/khairul169/garage-webui";
+    changelog = "https://github.com/khairul169/garage-webui/releases/tag/${finalAttrs.version}";
+    mainProgram = "garage-webui";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ griffi-gh ];
+  };
+})
