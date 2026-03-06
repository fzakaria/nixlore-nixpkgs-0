From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptoscan: init at 1.3.0
Date: Fri, 06 Mar 2026 12:21:29 +0000
Message-ID: <497200.patch.f6080789f022@nixpkgs.nixlore.dev>
In-Reply-To: <497200@nixpkgs.nixlore.dev>
References: <497200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497200/commits/f6080789f022ca9be9a0b488cc92bbc2ca90b262
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cryptographic Discovery Scanner

https://github.com/csnp/cryptoscan
---
 pkgs/by-name/cr/cryptoscan/package.nix | 44 ++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/cr/cryptoscan/package.nix

diff --git a/pkgs/by-name/cr/cryptoscan/package.nix b/pkgs/by-name/cr/cryptoscan/package.nix
new file mode 100644
index 000000000000..eb4744aaeb75
--- /dev/null
+++ b/pkgs/by-name/cr/cryptoscan/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cryptoscan";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "csnp";
+    repo = "cryptoscan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VHr3ZBYzmol3malv1fXQ22bChd4JF7iATp7OhJuLc24=";
+  };
+
+  vendorHash = "sha256-komX1AmHt2NoF1x6xsNa2RFkfVzOXfYEMPhT0zwMxjw=";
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
+  subPackages = [ "cmd/cryptoscan/" ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "version" ];
+
+  meta = {
+    description = "Cryptographic Discovery Scanner";
+    homepage = "https://github.com/csnp/cryptoscan";
+    changelog = "https://github.com/csnp/cryptoscan/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "cryptoscan";
+  };
+})
