From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jolt-tui: init at 1.2.0
Date: Sun, 12 Apr 2026 16:03:09 +0000
Message-ID: <509298.patch.687598cf2e4b@nixpkgs.nixlore.dev>
In-Reply-To: <509298@nixpkgs.nixlore.dev>
References: <509298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509298/commits/687598cf2e4b453ae545f43f2a04ef268a94b4f3
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jolt-tui/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/jo/jolt-tui/package.nix

diff --git a/pkgs/by-name/jo/jolt-tui/package.nix b/pkgs/by-name/jo/jolt-tui/package.nix
new file mode 100644
index 000000000000..3202e8d4ba1e
--- /dev/null
+++ b/pkgs/by-name/jo/jolt-tui/package.nix
@@ -0,0 +1,40 @@
+{
+  fetchFromGitHub,
+  lib,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "jolt-tui";
+  version = "1.2.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jordond";
+    repo = "jolt";
+    tag = finalAttrs.version;
+    hash = "sha256-A8X06Y7Ujl2rN4+op6ixbWaL4Tx9Toj6+jSgRhRcDRM=";
+  };
+
+  cargoHash = "sha256-5SKyKTQXqcRsmvyHfq4i7RcGiL+3lENcEXU1FgTGsek=";
+
+  cargoBuildFlags = [ "--package=jolt-tui" ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Terminal-based battery and energy monitor";
+    homepage = "https://getjolt.sh";
+    changelog = "https://github.com/jordond/jolt/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "jolt";
+    maintainers = with lib.maintainers; [ EpicEric ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
