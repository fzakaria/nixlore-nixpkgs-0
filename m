From: "Jonas Franke" <info@jonasfranke.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scalable-cli: init at 1.0.0
Date: Tue, 25 Aug 2026 11:33:54 +0000
Message-ID: <556378.patch.78415ceec40c@nixpkgs.nixlore.dev>
In-Reply-To: <556378@nixpkgs.nixlore.dev>
References: <556378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556378/commits/78415ceec40cbdc9f77190fee07bedf93255111a
X-GitHub-Login: JonasFranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: agy (Claude Sonnet 4.6)
---
 pkgs/by-name/sc/scalable-cli/package.nix | 45 ++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/sc/scalable-cli/package.nix

diff --git a/pkgs/by-name/sc/scalable-cli/package.nix b/pkgs/by-name/sc/scalable-cli/package.nix
new file mode 100644
index 000000000000..e70520eec032
--- /dev/null
+++ b/pkgs/by-name/sc/scalable-cli/package.nix
@@ -0,0 +1,45 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "scalable-cli";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ScalableCapital";
+    repo = "scalable-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-37ofxUflOgQfcFh5t1i+6FnrWtsRHUxafYYQbcAYgBQ=";
+  };
+
+  cargoHash = "sha256-P3CI304NP6T8Z5dI0A4KmeglezvGoiw7EL+oqXJi9UA=";
+
+  buildFeatures = [ "channel-prod" ];
+
+  # Tests are written against internal dev-channel configuration and fail
+  # when built with the channel-prod feature
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Scalable Capital CLI";
+    homepage = "https://github.com/ScalableCapital/scalable-cli";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jonasfranke ];
+    mainProgram = "sc";
+    platforms = lib.platforms.linux;
+  };
+})
