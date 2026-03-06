From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlsanalyzer: init at 0.2.2
Date: Fri, 06 Mar 2026 12:56:10 +0000
Message-ID: <497209.patch.322c6ae459b6@nixpkgs.nixlore.dev>
In-Reply-To: <497209@nixpkgs.nixlore.dev>
References: <497209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497209/commits/322c6ae459b6179ebc51eed46ca8caced68d5137
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLS/SSL security analyzer for quantum readiness assessment and
CNSA 2.0 compliance

https://github.com/csnp/tls-analyzer
---
 pkgs/by-name/tl/tlsanalyzer/package.nix | 44 +++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/tl/tlsanalyzer/package.nix

diff --git a/pkgs/by-name/tl/tlsanalyzer/package.nix b/pkgs/by-name/tl/tlsanalyzer/package.nix
new file mode 100644
index 000000000000..4eec25970fb5
--- /dev/null
+++ b/pkgs/by-name/tl/tlsanalyzer/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tlsanalyzer";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "csnp";
+    repo = "tls-analyzer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JrQqsDeucekAIc4gXGF5F2iq5UlHG3o6b43zwMdkzTs=";
+  };
+
+  vendorHash = "sha256-CPdAinTb3Yd7dPvDiTHrKk/xeJnO0aAYETWMkf34yWI=";
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.src.rev}"
+    "-X=main.date=1970-01-01T00:00:00Z"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  subPackages = [ "cmd/tlsanalyzer/" ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "version" ];
+
+  meta = {
+    description = "TLS/SSL security analyzer for quantum readiness assessment and CNSA 2.0 compliance";
+    homepage = "https://github.com/csnp/tls-analyzer";
+    changelog = "https://github.com/csnp/tls-analyzer/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "tlsanalyzer";
+  };
+})
