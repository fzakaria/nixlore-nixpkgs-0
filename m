From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paq: init at 1.1.1
Date: Tue, 29 Jul 2025 01:09:56 +0000
Message-ID: <429234.patch.37b3b2616ff5@nixpkgs.nixlore.dev>
In-Reply-To: <429234@nixpkgs.nixlore.dev>
References: <429234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429234/commits/37b3b2616ff5b3e78ade329db98f4a160b3fea7d
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paq/package.nix | 36 +++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/pa/paq/package.nix

diff --git a/pkgs/by-name/pa/paq/package.nix b/pkgs/by-name/pa/paq/package.nix
new file mode 100644
index 000000000000..37080aa8519f
--- /dev/null
+++ b/pkgs/by-name/pa/paq/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "paq";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "gregl83";
+    repo = "paq";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oB805M37oLLV2Nttchwzd6V2AUqCo8JFhj6Mfg/JfH0=";
+  };
+
+  cargoHash = "sha256-ziYcaUGYxp+gR5v/yxQElNGLugo3bJtjVwCaHiFkMpw=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Hash file or directory recursively";
+    homepage = "https://github.com/gregl83/paq";
+    changelog = "https://github.com/gregl83/paq/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lafrenierejm ];
+    mainProgram = "paq";
+  };
+})
