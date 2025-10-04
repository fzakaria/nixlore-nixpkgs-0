From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unftp: init at 0.15.1
Date: Sat, 04 Oct 2025 01:59:44 +0000
Message-ID: <448403.patch.1c60bfc73d38@nixpkgs.nixlore.dev>
In-Reply-To: <448403@nixpkgs.nixlore.dev>
References: <448403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448403/commits/1c60bfc73d38dac689436ea4c59dc87863af5994
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit de1de0eb13c999d2f2517f24b262484adf9e08a2)
---
 pkgs/by-name/un/unftp/package.nix | 38 +++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/un/unftp/package.nix

diff --git a/pkgs/by-name/un/unftp/package.nix b/pkgs/by-name/un/unftp/package.nix
new file mode 100644
index 000000000000..8b8d40608aca
--- /dev/null
+++ b/pkgs/by-name/un/unftp/package.nix
@@ -0,0 +1,38 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  versionCheckHook,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "unftp";
+  version = "0.15.1";
+
+  src = fetchFromGitHub {
+    owner = "bolcom";
+    repo = "unftp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M6+4AYE2Wls2+LoPx3LSLHIWgWu9SMOIaNLVbXWKqGY=";
+  };
+
+  cargoHash = "sha256-P3TjRzo1TJE1LW+jbF0HOWeVXYsvwaZ+5CI+kH4jZNQ=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "FTP(S) server with a couple of twists written in Rust";
+    homepage = "https://unftp.rs/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aiyion ];
+    mainProgram = "unftp";
+  };
+})
