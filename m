From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reknife: init at 1.8.0
Date: Sun, 20 Sep 2026 01:29:53 +0000
Message-ID: <565097.patch.34963528e488@nixpkgs.nixlore.dev>
In-Reply-To: <565097@nixpkgs.nixlore.dev>
References: <565097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565097/commits/34963528e4883797e3335260d7d762f70c4dc2ec
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool for reverse engineering binaries

https://github.com/bl4ckr0ss3/knife
---
 pkgs/by-name/re/reknife/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/re/reknife/package.nix

diff --git a/pkgs/by-name/re/reknife/package.nix b/pkgs/by-name/re/reknife/package.nix
new file mode 100644
index 000000000000..d125bd772915
--- /dev/null
+++ b/pkgs/by-name/re/reknife/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "reknife";
+  version = "1.8.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bl4ckr0ss3";
+    repo = "knife";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oloigIVxFpi3DEK4FaAEOzNeho/xWb/NU44Zez/eMmQ=";
+  };
+
+  cargoHash = "sha256-eIK4PyzdGV8TSvKa1XUVbtHWU7ZlPMiba/N0DYu7ps8=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for reverse engineering binaries";
+    homepage = "https://github.com/bl4ckr0ss3/knife";
+    changelog = "https://github.com/bl4ckr0ss3/knife/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "knife";
+  };
+})
