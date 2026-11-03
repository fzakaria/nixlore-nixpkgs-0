From: "Ryan Johnson" <ryan.johnson.code@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envsafe: init at 0.2.2
Date: Tue, 03 Nov 2026 08:46:17 +0000
Message-ID: <582589.patch.bf6a67d5c90f@nixpkgs.nixlore.dev>
In-Reply-To: <582589@nixpkgs.nixlore.dev>
References: <582589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582589/commits/bf6a67d5c90f3ef74ff63aec72f57b5b1475f3eb
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Grok Bot (AI agent)
---
 pkgs/by-name/en/envsafe/package.nix | 44 +++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/en/envsafe/package.nix

diff --git a/pkgs/by-name/en/envsafe/package.nix b/pkgs/by-name/en/envsafe/package.nix
new file mode 100644
index 000000000000..a989b37e735c
--- /dev/null
+++ b/pkgs/by-name/en/envsafe/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildDubPackage,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildDubPackage (finalAttrs: {
+  pname = "envsafe";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "dev-centr";
+    repo = "envsafe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TRShUixS39oIGaplZhxiWgXFcOdn3KYNdQ7PTlbKE1E=";
+  };
+
+  # envsafe has no dub dependencies
+  dubLock = {
+    dependencies = { };
+  };
+
+  doCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin/envsafe -t $out/bin
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Edit .env files safely from scripts and AI agents without exposing secret values";
+    homepage = "https://github.com/dev-centr/envsafe";
+    changelog = "https://github.com/dev-centr/envsafe/blob/v${finalAttrs.version}/CHANGELOG.adoc";
+    license = lib.licenses.mit;
+    mainProgram = "envsafe";
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
