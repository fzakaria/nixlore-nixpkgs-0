From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aube: init at 1.8.0
Date: Tue, 21 Apr 2026 06:46:44 +0000
Message-ID: <511999.patch.cd1a5d74be88@nixpkgs.nixlore.dev>
In-Reply-To: <511999@nixpkgs.nixlore.dev>
References: <511999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511999/commits/cd1a5d74be88b7cf3b872ac0fae14e9377116e88
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/aube/package.nix | 49 ++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/au/aube/package.nix

diff --git a/pkgs/by-name/au/aube/package.nix b/pkgs/by-name/au/aube/package.nix
new file mode 100644
index 000000000000..ad4b6408c1e9
--- /dev/null
+++ b/pkgs/by-name/au/aube/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  cmake,
+  gitMinimal,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "aube";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "endevco";
+    repo = "aube";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GiWg0f1LMGH0yEr97w2+p6CpC9zv4ZmP19gMsBlc+8w=";
+  };
+
+  cargoHash = "sha256-0L8bPxICB816zjZ6k98gg9isHocbb2oSAtDi8o7rG3U=";
+
+  nativeBuildInputs = [ cmake ]; # libz-ng-sys
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  postInstall = ''
+    rm -f $out/bin/generate-settings-docs
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Fast Node.js package manager";
+    homepage = "https://github.com/endevco/aube";
+    changelog = "https://github.com/endevco/aube/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chillcicada ];
+    mainProgram = "aube";
+  };
+})
