From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svt-vp9: init at 0.3.1
Date: Wed, 03 Dec 2025 11:20:43 +0000
Message-ID: <467448.patch.89d7403e6128@nixpkgs.nixlore.dev>
In-Reply-To: <467448@nixpkgs.nixlore.dev>
References: <467448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467448/commits/89d7403e61289e0b99a8f47b8cdfddaf69e3dd40
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-vp9/package.nix | 51 +++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/sv/svt-vp9/package.nix

diff --git a/pkgs/by-name/sv/svt-vp9/package.nix b/pkgs/by-name/sv/svt-vp9/package.nix
new file mode 100644
index 000000000000..4e1345e9af0d
--- /dev/null
+++ b/pkgs/by-name/sv/svt-vp9/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  yasm,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "svt-vp9";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "OpenVisualCloud";
+    repo = "SVT-VP9";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M7XpHCqTxGgk/UOlMR0jEXist6vGie6abRYLnVvC6sg=";
+  };
+
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    yasm
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "VP9-compliant encoder targeting performance levels applicable to both VOD and live video applications";
+    changelog = "https://github.com/OpenVisualCloud/SVT-VP9/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/OpenVisualCloud/SVT-VP9";
+    license = lib.licenses.bsd2Patent;
+    maintainers = with lib.maintainers; [
+      niklaskorz
+    ];
+    mainProgram = "SvtVp9EncApp";
+    platforms = [ "x86_64-linux" ];
+  };
+})
