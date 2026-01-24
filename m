From: "Valentin Boettcher" <hiro@protagon.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cos-cli: init at 0.1.0-git
Date: Sat, 24 Jan 2026 12:19:46 +0000
Message-ID: <483347.patch.73db7898f8e8@nixpkgs.nixlore.dev>
In-Reply-To: <483347@nixpkgs.nixlore.dev>
References: <483347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483347/commits/73db7898f8e8482623a7017a84253cf554106650
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cos-cli/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/co/cos-cli/package.nix

diff --git a/pkgs/by-name/co/cos-cli/package.nix b/pkgs/by-name/co/cos-cli/package.nix
new file mode 100644
index 000000000000..8be6f95e9b68
--- /dev/null
+++ b/pkgs/by-name/co/cos-cli/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+  cosmic-comp,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cos-cli";
+  version = "0.1.0-git";
+
+  src = fetchFromGitHub {
+    owner = "estin";
+    repo = "cos-cli";
+    rev = "9c23bd2f66b05e54e36a82f6dc93c14a62fc054f";
+    hash = "sha256-xTRJjgi3FDCKoxRdQU6Xuf2vV5PEZXWhNcon17LIbfw=";
+  };
+
+  cargoHash = "sha256-11jOmXTkp/J0j7BZuLltnSk4I5Ssj8iyeRvE2pYXDhw=";
+
+  doInstallCheck = true;
+
+  # TODO
+  # nativeInstallCheckInputs = [ versionCheckHook ];
+  # versionCheckProgram = #"${placeholder "out"}/bin/cos-cli";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A CLI utility for COSMIC Wayland toplevel and workspace management";
+
+    # TODO
+    # changelog = "https://github.com/cosmic-utils/cosmic-ctl/releases/tag/v${finalAttrs.version}";
+
+    homepage = "https://github.com/estin/cos-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hiro98 ];
+    mainProgram = "cos-cli";
+    inherit (cosmic-comp.meta) platforms;
+  };
+})
