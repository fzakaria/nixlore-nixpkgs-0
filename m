From: "debugactiveprocess" <49375302+debugactiveprocess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maldoctrace: init at 0.5.0
Date: Thu, 12 Nov 2026 10:20:51 +0000
Message-ID: <587112.patch.b4058e8742e6@nixpkgs.nixlore.dev>
In-Reply-To: <587112@nixpkgs.nixlore.dev>
References: <587112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587112/commits/b4058e8742e67848b4fde78777f25a4df195f821
X-GitHub-Login: debugactiveprocess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ma/maldoctrace/package.nix | 42 +++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ma/maldoctrace/package.nix

diff --git a/pkgs/by-name/ma/maldoctrace/package.nix b/pkgs/by-name/ma/maldoctrace/package.nix
new file mode 100644
index 000000000000..96ee0a811a0b
--- /dev/null
+++ b/pkgs/by-name/ma/maldoctrace/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "maldoctrace";
+  version = "0.5.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "debugactiveprocess";
+    repo = "MaldocTrace";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-p9MUKDCXFXBjpSieS/gHJtwqexclg0pHmxQQd06Glxg=";
+  };
+
+  vendorHash = "sha256-+IlBImZXl993J/TEPXF2vasZ2qnroPI7kPA+1pHJpcc=";
+
+  subPackages = [ "cmd/maldoctrace" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/debugactiveprocess/MaldocTrace.Version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "Analyzer for malicious Office documents that emulates VBA and Excel 4.0 macros";
+    homepage = "https://github.com/debugactiveprocess/MaldocTrace";
+    changelog = "https://github.com/debugactiveprocess/MaldocTrace/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ debugactiveprocess ];
+    mainProgram = "maldoctrace";
+  };
+})
