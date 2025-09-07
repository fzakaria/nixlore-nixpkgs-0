From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hgrep: init at 0.3.8
Date: Sun, 07 Sep 2025 09:45:38 +0000
Message-ID: <440858.patch.9fc608e17192@nixpkgs.nixlore.dev>
In-Reply-To: <440858@nixpkgs.nixlore.dev>
References: <440858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440858/commits/9fc608e171920520b96d34fb1fde1994aec2b903
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hg/hgrep/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/hg/hgrep/package.nix

diff --git a/pkgs/by-name/hg/hgrep/package.nix b/pkgs/by-name/hg/hgrep/package.nix
new file mode 100644
index 000000000000..c110c9814d37
--- /dev/null
+++ b/pkgs/by-name/hg/hgrep/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  version = "0.3.8";
+in
+rustPlatform.buildRustPackage {
+  pname = "hgrep";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "rhysd";
+    repo = "hgrep";
+    tag = "v${version}";
+    hash = "sha256-GcV6tZLhAtBE0/husOqZ3Gib9nXXg7kcxrNp9IK0eTo=";
+  };
+
+  cargoHash = "sha256-NxfWY9OoMNASlWE48njuAdTI11JAV+rzjD0OU2cHLsc=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Grep with human-friendly search results";
+    homepage = "https://github.com/rhysd/hgrep";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ axka ];
+    mainProgram = "hgrep";
+  };
+}
