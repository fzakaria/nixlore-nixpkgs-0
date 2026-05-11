From: "gwg313" <gwg313@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] splashboard: init at 1.4.0
Date: Mon, 11 May 2026 06:36:00 +0000
Message-ID: <518942.patch.ba653b11f713@nixpkgs.nixlore.dev>
In-Reply-To: <518942@nixpkgs.nixlore.dev>
References: <518942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518942/commits/ba653b11f7134d14b4b65f3f9979d44324a5949f
X-GitHub-Login: gwg313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: gwg313 <gwg313@pm.me>
---
 pkgs/by-name/sp/splashboard/package.nix | 43 +++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/sp/splashboard/package.nix

diff --git a/pkgs/by-name/sp/splashboard/package.nix b/pkgs/by-name/sp/splashboard/package.nix
new file mode 100644
index 000000000000..ff9e4a5109b4
--- /dev/null
+++ b/pkgs/by-name/sp/splashboard/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  oniguruma,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "splashboard";
+  version = "1.4.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "unhappychoice";
+    repo = "splashboard";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5qroM5wZtMmcFFGo6laCXCpT4jYuaWNsCWbGzkbYHz8=";
+  };
+
+  cargoHash = "sha256-CbJ+Nsifk7AB0BSdDw1k4qN4w0uPTDzQ9M0+gwDbp20=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    oniguruma
+  ];
+
+  env = {
+    RUSTONIG_SYSTEM_LIBONIG = true;
+  };
+
+  meta = {
+    description = "A customizable terminal splash screen with plugin-based data sources";
+    homepage = "https://github.com/unhappychoice/splashboard";
+    changelog = "https://github.com/unhappychoice/splashboard/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ gwg313 ];
+    mainProgram = "splashboard";
+  };
+})
