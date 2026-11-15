From: =?utf-8?q?Hanu=C5=A1?= <93769207+b6d5b38e0d7ae6bd0d951815cd92df43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oxmgr: init at 0.6.0
Date: Sun, 15 Nov 2026 15:51:01 +0000
Message-ID: <588645.patch.fa60cfcdfa5e@nixpkgs.nixlore.dev>
In-Reply-To: <588645@nixpkgs.nixlore.dev>
References: <588645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588645/commits/fa60cfcdfa5e10a6075d9c699abf4eebd64834d9
X-GitHub-Login: b6d5b38e0d7ae6bd0d951815cd92df43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxmgr/package.nix | 47 +++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ox/oxmgr/package.nix

diff --git a/pkgs/by-name/ox/oxmgr/package.nix b/pkgs/by-name/ox/oxmgr/package.nix
new file mode 100644
index 000000000000..fca25b910584
--- /dev/null
+++ b/pkgs/by-name/ox/oxmgr/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  gitMinimal,
+  apple-sdk_15,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oxmgr";
+  version = "0.6.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Vladimir-Urik";
+    repo = "OxMgr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Uh/HwbRRtMAxWD1xwgFK0PtCQbMeKn7p3PP/FtiLNoo=";
+  };
+
+  cargoHash = "sha256-Ti0KWdPP6U8wr8vdZP9gx7uj7Ew1/IRDE6vFDBDNzXI=";
+
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_15
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Lightweight language-agnostic process manager";
+    homepage = "https://oxmgr.empellio.com";
+    changelog = "https://github.com/Vladimir-Urik/OxMgr/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ b6d5b38e0d7ae6bd0d951815cd92df43 ];
+    mainProgram = "oxmgr";
+  };
+})
