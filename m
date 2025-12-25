From: "ehrenschwan" <luca@ehrenschwan.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] argonaut: init at 2.14.1
Date: Thu, 25 Dec 2025 11:17:52 +0000
Message-ID: <474068.patch.bfdb4e398ce6@nixpkgs.nixlore.dev>
In-Reply-To: <474068@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068/commits/bfdb4e398ce6891a2a297290f67c7fcbef8e64a6
X-GitHub-Login: ehrenschwan-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

argonaut: init at 2.12.0
---
 pkgs/by-name/ar/argonaut/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ar/argonaut/package.nix

diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
new file mode 100644
index 000000000000..4625009caec2
--- /dev/null
+++ b/pkgs/by-name/ar/argonaut/package.nix
@@ -0,0 +1,53 @@
+{
+  buildGoModule,
+  lib,
+  fetchFromGitHub,
+  testers,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "argonaut";
+  version = "2.14.1";
+
+  src = fetchFromGitHub {
+    owner = "darksworm";
+    repo = "argonaut";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vD7XDgENQWexNNMq41W0eC0snUA+JUZeXIBTCH1lbks=";
+  };
+
+  vendorHash = "sha256-xln/WmZbi0+rHqMMHRgt0ar/EaBDNscCsd/NckJZnMw=";
+  proxyVendor = true;
+  subPackages = [ "cmd/app" ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.appVersion=${finalAttrs.version}"
+    "-X main.commit=${finalAttrs.version}"
+    "-X main.buildDate=1970-01-01T00:00:00Z"
+  ];
+
+  doCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  postInstall = ''
+    mv $out/bin/app $out/bin/argonaut
+  '';
+
+  meta = {
+    description = "Keyboard-first terminal UI for Argo CD";
+    homepage = "https://github.com/darksworm/argonaut";
+    changelog = "https://github.com/darksworm/argonaut/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "argonaut";
+    maintainers = with lib.maintainers; [
+      ehrenschwan-gh
+    ];
+  };
+})
