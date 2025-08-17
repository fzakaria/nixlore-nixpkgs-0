From: "Rein" <rein@rein.icu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tukai: init at 0.2.3
Date: Sun, 17 Aug 2025 20:56:37 +0000
Message-ID: <434554.patch.62674262590c@nixpkgs.nixlore.dev>
In-Reply-To: <434554@nixpkgs.nixlore.dev>
References: <434554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434554/commits/62674262590cc7b17b56e5f08ee6a52899a44616
X-GitHub-Login: re1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tukai/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/tu/tukai/package.nix

diff --git a/pkgs/by-name/tu/tukai/package.nix b/pkgs/by-name/tu/tukai/package.nix
new file mode 100644
index 000000000000..580514d0333d
--- /dev/null
+++ b/pkgs/by-name/tu/tukai/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tukai";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "hlsxx";
+    repo = "tukai";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YJtna4NIk9mmwymepFSZB8viUSPDU4XouRE5GCujSmk=";
+  };
+
+  cargoHash = "sha256-1V1DrewPGDJWmOoYdtK1HS/t83zFac/tgatfDTKxAmA=";
+
+  nativeBuildInputs = [
+    pkg-config
+    writableTmpDirAsHomeHook
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal-based touch typing application";
+    homepage = "https://github.com/hlsxx/tukai";
+    changelog = "https://github.com/hlsxx/tukai/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      rein
+    ];
+    mainProgram = "tukai";
+  };
+})
