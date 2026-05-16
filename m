From: "Peter Retzlaff" <pe.retzlaff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blazingjj: init at 0.8.0
Date: Sat, 16 May 2026 21:18:59 +0000
Message-ID: <521100.patch.fa1a30b6b1dd@nixpkgs.nixlore.dev>
In-Reply-To: <521100@nixpkgs.nixlore.dev>
References: <521100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521100/commits/fa1a30b6b1dd3b905eb33f2eb2e30e3cb9102edd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3dcfb6acc6c71ee530cc0b68ff81f105604d1605)
---
 pkgs/by-name/bl/blazingjj/package.nix | 50 +++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/bl/blazingjj/package.nix

diff --git a/pkgs/by-name/bl/blazingjj/package.nix b/pkgs/by-name/bl/blazingjj/package.nix
new file mode 100644
index 000000000000..e399293e9b26
--- /dev/null
+++ b/pkgs/by-name/bl/blazingjj/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  jujutsu,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "blazingjj";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "blazingjj";
+    repo = "blazingjj";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vefD93gzT6WEplpnYiENtzXLSeXBo+9K3/RYpSBafDs=";
+  };
+
+  cargoHash = "sha256-E/xddxdvCDWH1xPn/CPXFyJIHg1Dy6EG3VZMZouWHQY=";
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  nativeCheckInputs = [
+    jujutsu
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/blazingjj \
+      --prefix PATH : ${lib.makeBinPath [ jujutsu ]}
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "TUI for Jujutsu/jj";
+    homepage = "https://github.com/blazingjj/blazingjj";
+    changelog = "https://github.com/blazingjj/blazingjj/releases/tag/v${finalAttrs.version}";
+    mainProgram = "blazingjj";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      peret
+    ];
+  };
+})
