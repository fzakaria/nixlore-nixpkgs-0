From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulncheck: init at 1.3.0
Date: Sat, 21 Nov 2026 00:20:49 +0000
Message-ID: <591093.patch.fb34250c5aa1@nixpkgs.nixlore.dev>
In-Reply-To: <591093@nixpkgs.nixlore.dev>
References: <591093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591093/commits/fb34250c5aa1433051ee8c02e24c90e464d51ccf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command line tool for VulnCheck

https://github.com/vulncheck-oss/cli
---
 pkgs/by-name/vu/vulncheck/package.nix | 51 +++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/vu/vulncheck/package.nix

diff --git a/pkgs/by-name/vu/vulncheck/package.nix b/pkgs/by-name/vu/vulncheck/package.nix
new file mode 100644
index 000000000000..2cd4ce746614
--- /dev/null
+++ b/pkgs/by-name/vu/vulncheck/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "vulncheck";
+  version = "1.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vulncheck-oss";
+    repo = "cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Pi0NyfCK+v3XeiouV52ykylcEITAbO/eucsU5U46i0E=";
+  };
+
+  subPackages = [ "cmd/vulncheck/" ];
+
+  vendorHash = "sha256-UkjaVXGa5BL2QJfBGcQOFLV3LgrmtfqtGw4yQkqvr4c=";
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  ldflags = [
+    "-s"
+    "-X=github.com/vulncheck-oss/cli/internal/build.Version=${finalAttrs.version}"
+    "-X=github.com/vulncheck-oss/cli/internal/build.Date=1970-01-01T00:00:00Z"
+  ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "version" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command line tool for VulnCheck";
+    homepage = "https://github.com/vulncheck-oss/cli";
+    changelog = "https://github.com/vulncheck-oss/cli/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "vulncheck";
+  };
+})
