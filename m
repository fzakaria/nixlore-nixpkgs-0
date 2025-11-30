From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtop: init at 0.6.3
Date: Sun, 30 Nov 2025 20:48:58 +0000
Message-ID: <466657.patch.616bc057cc28@nixpkgs.nixlore.dev>
In-Reply-To: <466657@nixpkgs.nixlore.dev>
References: <466657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466657/commits/616bc057cc280822c6d43c05a19dfb18c6156e56
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtop/package.nix | 37 ++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/dt/dtop/package.nix

diff --git a/pkgs/by-name/dt/dtop/package.nix b/pkgs/by-name/dt/dtop/package.nix
new file mode 100644
index 000000000000..434f1b61e2cc
--- /dev/null
+++ b/pkgs/by-name/dt/dtop/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dtop";
+  version = "0.6.3";
+
+  src = fetchFromGitHub {
+    owner = "amir20";
+    repo = "dtop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IAaAJFwZivN6Eq6/h1cX4zeiLBJSmfS6VqKZY9ySD8Y=";
+  };
+
+  cargoHash = "sha256-23EK6pTLiBl0Vhh+GqfzeHagj7ah1YqaSJdalonlAnA=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal dashboard for Docker monitoring across multiple hosts with Dozzle integration";
+    homepage = "https://dtop.dev/";
+    downloadPage = "https://github.com/amir20/dtop";
+    changelog = "https://github.com/amir20/dtop/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "dtop";
+  };
+})
