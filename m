From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urx: init at 0.9.0
Date: Tue, 21 Apr 2026 15:53:07 +0000
Message-ID: <512126.patch.388e5fcb501f@nixpkgs.nixlore.dev>
In-Reply-To: <512126@nixpkgs.nixlore.dev>
References: <512126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512126/commits/388e5fcb501fb241ad4957fb06157fd477e9de8b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracts URLs from OSINT Archives for Security Insights

https://github.com/hahwul/urx
---
 pkgs/by-name/ur/urx/package.nix | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ur/urx/package.nix

diff --git a/pkgs/by-name/ur/urx/package.nix b/pkgs/by-name/ur/urx/package.nix
new file mode 100644
index 000000000000..30bb239ca171
--- /dev/null
+++ b/pkgs/by-name/ur/urx/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  sqlite,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "urx";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "hahwul";
+    repo = "urx";
+    tag = finalAttrs.version;
+    hash = "sha256-NSPEAA+tD1CdCjRj3myQB8bPdMhT7H76qAIIWx2z++I=";
+  };
+
+  cargoHash = "sha256-nPm4ofmu03Rb12spjb+m36C6EauJIppgqTkX1oJF3uk=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ sqlite ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  __structuredAttrs = true;
+
+  checkFlags = [
+    # Tests require network access
+    "--skip=providers"
+    "--skip=network::client::tests"
+  ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = {
+    description = "Extracts URLs from OSINT Archives for Security Insights";
+    homepage = "https://github.com/hahwul/urx";
+    changelog = "https://github.com/hahwul/urx/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "urx";
+  };
+})
