From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mcdu: init at 0.6.0
Date: Mon, 09 Nov 2026 18:41:03 +0000
Message-ID: <585625.patch.1aae4abf3226@nixpkgs.nixlore.dev>
In-Reply-To: <585625@nixpkgs.nixlore.dev>
References: <585625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585625/commits/1aae4abf3226bdd05faf4e219b1c53f0b3a110ef
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/mc/mcdu/package.nix | 37 ++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcdu/package.nix

diff --git a/pkgs/by-name/mc/mcdu/package.nix b/pkgs/by-name/mc/mcdu/package.nix
new file mode 100644
index 000000000000..62491189b25f
--- /dev/null
+++ b/pkgs/by-name/mc/mcdu/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mcdu";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "mikalv";
+    repo = "mcdu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WTEA4baUTLoMrYMoF6V0rOCqHo1g1Zs8iA3CIp1F7zQ=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-9dtiJjpXDjDsZjiHFoyZ8QWlH+MK6i00f5fQ87EVXe4=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI disk usage analyzer and developer cleanup tool";
+    homepage = "https://github.com/mikalv/mcdu";
+    changelog = "https://github.com/mikalv/mcdu/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jtrv ];
+    mainProgram = "mcdu";
+  };
+})
