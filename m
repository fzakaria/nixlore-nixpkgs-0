From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyscan: init at 0.1.4
Date: Sun, 23 Aug 2026 14:58:44 +0000
Message-ID: <555765.patch.f932fce7d614@nixpkgs.nixlore.dev>
In-Reply-To: <555765@nixpkgs.nixlore.dev>
References: <555765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555765/commits/f932fce7d614c2e88f262887f1590d5ab6c8abfa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python dependency vulnerability scanner

https://github.com/ohaswin/pyscan
---
 pkgs/by-name/py/pyscan/package.nix | 60 ++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/py/pyscan/package.nix

diff --git a/pkgs/by-name/py/pyscan/package.nix b/pkgs/by-name/py/pyscan/package.nix
new file mode 100644
index 000000000000..7482b3eb7691
--- /dev/null
+++ b/pkgs/by-name/py/pyscan/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  cargo,
+  fetchFromGitHub,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  python3Packages,
+  rustc,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "pyscan";
+  version = "0.1.4";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ohaswin";
+    repo = "pyscan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-n1mwOYntWyW7lPKPLgG7PteTRh3mly5vqbKy2R/9xnw=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-QzFUoHfvjd6ZMkKIsGXIVyks2LxdJblIiQccsOoYcJs=";
+  };
+
+  build-system = [
+    cargo
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
+
+  buildInputs = [ openssl ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  # Project has no test
+  doCheck = false;
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python dependency vulnerability scanner";
+    homepage = "https://github.com/ohaswin/pyscan";
+    changelog = "https://github.com/ohaswin/pyscan/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pyscan";
+  };
+})
