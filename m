From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qml-language-server: init at 1.7.0
Date: Fri, 01 May 2026 20:33:59 +0000
Message-ID: <515608.patch.16c29d85ebc6@nixpkgs.nixlore.dev>
In-Reply-To: <515608@nixpkgs.nixlore.dev>
References: <515608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515608/commits/16c29d85ebc620c4e52980f1f2d0ce2a4898d426
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qm/qml-language-server/package.nix        | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/qm/qml-language-server/package.nix

diff --git a/pkgs/by-name/qm/qml-language-server/package.nix b/pkgs/by-name/qm/qml-language-server/package.nix
new file mode 100644
index 000000000000..ee93876cfe25
--- /dev/null
+++ b/pkgs/by-name/qm/qml-language-server/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "qml-language-server";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "cushycush";
+    repo = "qml-language-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1VWTqzVWCJRW2X2xSivdGKul64OEwIVurNqBT3LloqQ=";
+  };
+
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-J+0kFTKgluf+mabJepW+MGXUdHqYLFaUVAZEWcyHmyk=";
+
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  # Regenerate the built-in grammars bundle
+  preBuild = ''
+    make gen-grammar
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Go-based Language Server for QML that provides intelligent code editing features";
+    homepage = "https://github.com/cushycush/qml-language-server";
+    changelog = "https://github.com/cushycush/qml-language-server/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+    mainProgram = "qml-language-server";
+  };
+})
