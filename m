From: "Ruixi-rebirth" <ruixirebirth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] async-autotiling: init at 0.1.0
Date: Thu, 23 Oct 2025 08:16:22 +0000
Message-ID: <454816.patch.dc08ddd2243f@nixpkgs.nixlore.dev>
In-Reply-To: <454816@nixpkgs.nixlore.dev>
References: <454816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454816/commits/dc08ddd2243f71f1e277339558a75b302d8b9581
X-GitHub-Login: Ruixi-rebirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/async-autotiling/package.nix | 37 ++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/as/async-autotiling/package.nix

diff --git a/pkgs/by-name/as/async-autotiling/package.nix b/pkgs/by-name/as/async-autotiling/package.nix
new file mode 100644
index 000000000000..9eee1b769513
--- /dev/null
+++ b/pkgs/by-name/as/async-autotiling/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "async-autotiling";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Ruixi-rebirth";
+    repo = "async-autotiling";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iBV1IA/UE96RTfekWtfpMTVUGQlCDMqzpIGTpGEoJ+8=";
+  };
+
+  cargoHash = "sha256-0kNjcM/dnPFvJdaIipTzeSICGMu8RdmfIP1g4YCAyZQ=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Automatically switch between horizontal/vertical split layout for sway(and possibly i3)";
+    homepage = "https://github.com/Ruixi-rebirth/async-autotiling";
+    changelog = "https://github.com/Ruixi-rebirth/async-autotiling/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ Ruixi-rebirth ];
+    mainProgram = "async-autotiling";
+  };
+})
