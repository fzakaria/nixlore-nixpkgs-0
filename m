From: "Emilia Daelman" <emilia.daelman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sc2-smurf-detector: init at 0.1.2
Date: Wed, 31 Dec 2025 15:05:15 +0000
Message-ID: <475627.patch.5c7cde91a747@nixpkgs.nixlore.dev>
In-Reply-To: <475627@nixpkgs.nixlore.dev>
References: <475627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475627/commits/5c7cde91a7478f1e3694a0cbc5241796b48e682e
X-GitHub-Login: 0xMillyByte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/sc/sc2-smurf-detector/package.nix | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/sc/sc2-smurf-detector/package.nix

diff --git a/pkgs/by-name/sc/sc2-smurf-detector/package.nix b/pkgs/by-name/sc/sc2-smurf-detector/package.nix
new file mode 100644
index 000000000000..d5c3a77de32d
--- /dev/null
+++ b/pkgs/by-name/sc/sc2-smurf-detector/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  pkg-config,
+  openssl,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sc2-smurf-detector";
+  version = "0.1.2";
+
+  src = fetchFromGitea {
+    domain = "git.kittycloud.eu";
+    owner = "mizule";
+    repo = "sc2-smurf-detector";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9vpbnp+q5QAOn+EpuwXG4LfruB999v2SEvYLhfMg8II=";
+  };
+
+  cargoHash = "sha256-Wm4/KmuAz9lno9vAsSwVykL2kQNf88kE3+zao3keRWI=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "CLI tool to detect smurfs in StarCraft II by analyzing opponent match history via SC2 Pulse";
+    homepage = "https://git.kittycloud.eu/mizule/sc2-smurf-detector";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ _0xMillyByte ];
+    mainProgram = "sc2-smurf-detector";
+  };
+})
