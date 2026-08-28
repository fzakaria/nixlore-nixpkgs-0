From: "Pedro Alves" <pta2002@pta2002.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upbrr: init at 0.4.0
Date: Fri, 28 Aug 2026 15:24:48 +0000
Message-ID: <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
In-Reply-To: <557438@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438/commits/ea9dc6dec0c4c5fc00f79aa5cadc410e48b0a2b3
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upbrr/package.nix | 113 ++++++++++++++++++++++++++++++
 1 file changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/up/upbrr/package.nix

diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
new file mode 100644
index 000000000000..74fbe5089180
--- /dev/null
+++ b/pkgs/by-name/up/upbrr/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  versionCheckHook,
+  stdenvNoCC,
+  nix-update-script,
+  nodejs-slim_24,
+  pnpm_11,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpmBuildHook,
+  ffmpeg-headless,
+  makeBinaryWrapper,
+}:
+let
+  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_24; };
+in
+buildGo127Module (finalAttrs: {
+  pname = "upbrr";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "autobrr";
+    repo = "upbrr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BouCKS4sz4Immx6OM7XackRcYJWSlSUwv7dSdZ6jo8s=";
+  };
+
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-B0+552arHY1tGKU3U0S41/fmWekHQRHRyO6dKppc6jk=";
+
+  subPackages = [ "cmd/upbrr" ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postConfigure = ''
+    cp -R ${finalAttrs.passthru.upbrr-webui}/. "internal/webserver/assets"
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/upbrr \
+      --prefix PATH : ${lib.makeBinPath [ ffmpeg-headless ]}
+  '';
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.src.tag}"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru = {
+    upbrr-webui = stdenvNoCC.mkDerivation (finalAttrs': {
+      pname = "${finalAttrs.pname}-webui";
+      inherit (finalAttrs) src version;
+
+      __structuredAttrs = true;
+
+      nativeBuildInputs = [
+        nodejs-slim_24
+        pnpmConfigHook
+        pnpmBuildHook
+        pnpm
+      ];
+
+      sourceRoot = "${finalAttrs.src.name}/webui";
+
+      pnpmDeps = fetchPnpmDeps {
+        inherit pnpm;
+        inherit (finalAttrs')
+          pname
+          src
+          sourceRoot
+          ;
+        fetcherVersion = 4;
+        hash = "sha256-0KQ5TmPTmVvvqsiVm/rhT6i7v/Dd+JzWU0uhVGQwKhk=";
+      };
+
+      pnpmBuildScript = "build:bundle";
+
+      installPhase = ''
+        runHook preInstall
+        cp -r dist $out
+        runHook postInstall
+      '';
+    });
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage=upbrr-webui"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Guided upload preparation tool for private torrent trackers";
+    license = lib.licenses.gpl2Plus;
+    homepage = "https://upbrr.com";
+    changelog = "https://github.com/autobrr/upbrr/releases/tag/${finalAttrs.src.tag}";
+    maintainers = with lib.maintainers; [
+      pta2002
+    ];
+    mainProgram = "upbrr";
+  };
+})
