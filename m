From: "Ifiok Jr." <ifiokotung@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] knope: init at 0.22.2
Date: Sun, 15 Feb 2026 07:18:52 +0000
Message-ID: <490592.patch.625cf01861fb@nixpkgs.nixlore.dev>
In-Reply-To: <490592@nixpkgs.nixlore.dev>
References: <490592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490592/commits/625cf01861fb85acd95ddeb138f2987cb91655c3
X-GitHub-Login: ifiokjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knope/package.nix | 49 +++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/kn/knope/package.nix

diff --git a/pkgs/by-name/kn/knope/package.nix b/pkgs/by-name/kn/knope/package.nix
new file mode 100644
index 000000000000..bb7ede9c8fba
--- /dev/null
+++ b/pkgs/by-name/kn/knope/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "knope";
+  version = "0.22.2";
+
+  src = fetchFromGitHub {
+    owner = "knope-dev";
+    repo = "knope";
+    tag = "knope/v${finalAttrs.version}";
+    hash = "sha256-8vR1kNx1UFwROCRm1LtrTcBmiZoKZ9sXP5MdAvYWLRI=";
+  };
+
+  cargoHash = "sha256-69x6tErSmH3QcQGIu9jc77JlWkm+Z+2Yae5CjzsfiQk=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  # Integration tests require git and network access
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^knope/v(.*)$"
+    ];
+  };
+
+  meta = {
+    description = "A command line tool for automating common development tasks";
+    homepage = "https://knope.tech";
+    changelog = "https://github.com/knope-dev/knope/blob/knope/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ifiokjr ];
+    mainProgram = "knope";
+  };
+})
