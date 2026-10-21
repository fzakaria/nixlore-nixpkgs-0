From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootvine: init at 0.1.3
Date: Wed, 21 Oct 2026 07:31:54 +0000
Message-ID: <576720.patch.d297e826571a@nixpkgs.nixlore.dev>
In-Reply-To: <576720@nixpkgs.nixlore.dev>
References: <576720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576720/commits/d297e826571aec029f4820bde0f75ee305009fba
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootvine/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/bo/bootvine/package.nix

diff --git a/pkgs/by-name/bo/bootvine/package.nix b/pkgs/by-name/bo/bootvine/package.nix
new file mode 100644
index 000000000000..b29f6964f91d
--- /dev/null
+++ b/pkgs/by-name/bo/bootvine/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  pkg-config,
+  dbus,
+  systemdLibs,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bootvine";
+  version = "0.1.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "wvhulle";
+    repo = "bootvine";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WzqLbOcOokwn2XT62YdD3llWZbNhMl/STbJb2Yn2/pQ=";
+  };
+
+  cargoHash = "sha256-uoWys8kdGUZ3YeriNLsU8we/kSTvCswQkzdnhTIEtCY=";
+
+  cargoBuildFlags = [
+    "--bin"
+    "bootvine"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+    systemdLibs
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://codeberg.org/wvhulle/bootvine/releases/tag/${finalAttrs.src.tag}";
+    description = "Boot animation showing stages of systemd as a tree";
+    homepage = "https://codeberg.org/wvhulle/bootvine";
+    license = lib.licenses.mit;
+    mainProgram = "bootvine";
+    maintainers = with lib.maintainers; [ wvhulle ];
+  };
+})
