From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fingerd: package the Go finger daemon
Date: Fri, 01 May 2026 21:31:33 +0000
Message-ID: <515621.patch.321a8ab9da6a@nixpkgs.nixlore.dev>
In-Reply-To: <515621@nixpkgs.nixlore.dev>
References: <515621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515621/commits/321a8ab9da6a299735162aa9f30efce75f91b387
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the pinned upstream Go server, keep its version check and expose the NixOS VM test through passthru. Structured attributes make the derivation interface explicit.

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/fi/fingerd/package.nix | 56 +++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/fi/fingerd/package.nix

diff --git a/pkgs/by-name/fi/fingerd/package.nix b/pkgs/by-name/fi/fingerd/package.nix
new file mode 100644
index 000000000000..bae23af46884
--- /dev/null
+++ b/pkgs/by-name/fi/fingerd/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  nixosTests,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "fingerd";
+  version = "0.2.2-unstable-2025-11-20";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "PennockTech";
+    repo = "fingerd";
+    rev = "e013afe1594aa166aa00fcc38530aa5ab93030c8";
+    hash = "sha256-kBEdpiLv0cDNx0QKioPXCVck3n2r9GzY9cVRWb1fTa0=";
+  };
+
+  vendorHash = "sha256-14dLQw6E2QfPH1cYRgGR6ymvbFTsizk3Zsx5ZBpcN6s=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.fingerVersion=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.basic = nixosTests.fingerd;
+  };
+
+  meta = {
+    description = "Finger protocol server written in Go with security designed in from the beginning";
+    longDescription = ''
+      A finger protocol server, written in a safe programming language, with security
+      designed in from the beginning and guidance on sandboxing. No operating-system
+      information is revealed, only information explicitly chosen for disclosure.
+    '';
+    homepage = "https://github.com/PennockTech/fingerd";
+    changelog = "https://github.com/PennockTech/fingerd/commits/main/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "fingerd";
+    platforms = lib.platforms.unix;
+  };
+})
