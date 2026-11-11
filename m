From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dt8852: init at 0.9.2
Date: Wed, 11 Nov 2026 19:37:40 +0000
Message-ID: <586877.patch.c3d4c681b144@nixpkgs.nixlore.dev>
In-Reply-To: <586877@nixpkgs.nixlore.dev>
References: <586877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586877/commits/c3d4c681b144940f24f08c260300fae5e1e77873
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dt8852/package.nix | 45 ++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/dt/dt8852/package.nix

diff --git a/pkgs/by-name/dt/dt8852/package.nix b/pkgs/by-name/dt/dt8852/package.nix
new file mode 100644
index 000000000000..971bcd847ac0
--- /dev/null
+++ b/pkgs/by-name/dt/dt8852/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  udev,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dt8852";
+  version = "0.9.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "drupol";
+    repo = "dt8852";
+    tag = finalAttrs.version;
+    hash = "sha256-MjV1otIOQa5r6/JRaV+wdxFgP9zbcCjqqAW5vowN82U=";
+  };
+
+  cargoHash = "sha256-9ZnNDXlkWvi06Q/HtV/mFq4posHu5ALOnZHYboh4GTo=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    udev
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Driver and command-line tool for the CEM DT-8852 sound level meter";
+    homepage = "https://github.com/drupol/dt8852";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "dt8852";
+  };
+})
