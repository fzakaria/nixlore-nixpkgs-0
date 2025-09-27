From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cavezofphear: init at 0.6.2
Date: Sat, 27 Sep 2025 12:48:43 +0000
Message-ID: <446633.patch.a04d83bdbea9@nixpkgs.nixlore.dev>
In-Reply-To: <446633@nixpkgs.nixlore.dev>
References: <446633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446633/commits/a04d83bdbea9821d66d0f3509343c3b5a64ae5d4
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cavezofphear/package.nix | 52 ++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ca/cavezofphear/package.nix

diff --git a/pkgs/by-name/ca/cavezofphear/package.nix b/pkgs/by-name/ca/cavezofphear/package.nix
new file mode 100644
index 000000000000..c478b0942c81
--- /dev/null
+++ b/pkgs/by-name/ca/cavezofphear/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  help2man,
+  ncurses,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cavezofphear";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "AMDmi3";
+    repo = "cavezofphear";
+    tag = finalAttrs.version;
+    hash = "sha256-SiwJJOwCsKtZPri+aBuuMvF0ZCmLECQzkX1U/B3GVPQ=";
+  };
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    cmake
+    help2man
+  ];
+
+  buildInputs = [ ncurses ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "SYSTEMWIDE" true)
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Console Boulder Dash / Digger-like game";
+    homepage = "https://github.com/AMDmi3/cavezofphear";
+    changelog = "https://github.com/AMDmi3/cavezofphear/blob/master/ChangeLog.md";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "phear";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+})
