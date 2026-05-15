From: "Peter Retzlaff" <pe.retzlaff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blazingjj: init at 0.8.0
Date: Fri, 15 May 2026 08:58:22 +0000
Message-ID: <520367.patch.3dcfb6acc6c7@nixpkgs.nixlore.dev>
In-Reply-To: <520367@nixpkgs.nixlore.dev>
References: <520367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520367/commits/3dcfb6acc6c71ee530cc0b68ff81f105604d1605
X-GitHub-Login: peret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
