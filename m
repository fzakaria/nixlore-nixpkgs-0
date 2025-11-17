From: "Pedro Alves" <pta2002@pta2002.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qui: init at 1.7.0
Date: Mon, 17 Nov 2025 12:32:31 +0000
Message-ID: <462564.patch.dd97d6d4a55e@nixpkgs.nixlore.dev>
In-Reply-To: <462564@nixpkgs.nixlore.dev>
References: <462564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462564/commits/dd97d6d4a55e9fedf923bafc9b32436f5d34d709
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qui/package.nix | 87 +++++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/qu/qui/package.nix

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
new file mode 100644
index 000000000000..bb25114d8c90
--- /dev/null
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  stdenvNoCC,
+  nix-update-script,
+  nodejs,
+  pnpm_9,
+  typescript,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "qui";
+  version = "1.7.0";
+  src = fetchFromGitHub {
+    owner = "autobrr";
+    repo = "qui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CbPdngskDCAAhmsj5DPdnviZSWM0bO13Pbe7wRwaNaw=";
+  };
+
+  qui-web = stdenvNoCC.mkDerivation (finalAttrs': {
+    pname = "${finalAttrs.pname}-web";
+    inherit (finalAttrs) src version;
+
+    nativeBuildInputs = [
+      nodejs
+      pnpm_9.configHook
+      typescript
+    ];
+
+    sourceRoot = "${finalAttrs.src.name}/web";
+
+    pnpmDeps = pnpm_9.fetchDeps {
+      inherit (finalAttrs')
+        pname
+        version
+        src
+        sourceRoot
+        ;
+      fetcherVersion = 2;
+      hash = "sha256-WKoWts+/TGcGy/rFEJN3Qn/vq+gj+Mq+VcTYowEyvus=";
+    };
+
+    postBuild = ''
+      pnpm run build
+    '';
+
+    installPhase = ''
+      cp -r dist $out
+    '';
+  });
+
+  vendorHash = "sha256-rmUEFX8UzxEN7XaJ8Zj+kj3z1pwLkq3FTYzbPWnifW0=";
+
+  preBuild = ''
+    cp -r ${finalAttrs.qui-web}/* web/dist
+  '';
+
+  ldflags = [
+    "-X github.com/autobrr/qui/internal/buildinfo.Version=${finalAttrs.version}"
+    "-X main.PolarOrgID="
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--subpackage"
+      "qui-web"
+    ];
+  };
+
+  meta = {
+    description = "Modern alternative webUI for qBittorrent, with multi-instance support";
+    license = lib.licenses.gpl2Plus;
+    homepage = "https://github.com/autobrr/qui";
+    changelog = "https://github.com/autobrr/qui/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ pta2002 ];
+    mainProgram = "qui";
+    platforms = lib.platforms.unix;
+  };
+})
