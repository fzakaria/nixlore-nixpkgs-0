From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rgl: init at 0.17.0
Date: Sat, 03 Jan 2026 02:00:25 +0000
Message-ID: <476469.patch.7bed6b7c208b@nixpkgs.nixlore.dev>
In-Reply-To: <476469@nixpkgs.nixlore.dev>
References: <476469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476469/commits/7bed6b7c208bf9860ed2b36c1533881144900695
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authroed-by: adam <me@adamperkowski.dev>
Co-authroed-by: Sizhe Zhao <prc.zhao@outlook.com>
(cherry picked from commit 78d939d62468dca3159dc2614f16a8c5c394c6cf)
---
 pkgs/by-name/rg/rgl/package.nix | 40 +++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/rg/rgl/package.nix

diff --git a/pkgs/by-name/rg/rgl/package.nix b/pkgs/by-name/rg/rgl/package.nix
new file mode 100644
index 000000000000..ead2adb11887
--- /dev/null
+++ b/pkgs/by-name/rg/rgl/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rgl";
+  version = "0.17.0";
+
+  src = fetchFromGitHub {
+    owner = "ink0rr";
+    repo = "rgl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kucD1FosCV2dxhLzxpOv/HvsqddH3NiAEVkqGTWTmGE=";
+  };
+
+  cargoHash = "sha256-/BeT18tIucgq1b5js+7QX0d1OyF5drNWMAFtv+g/XtM=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Add-on Compiler for the Bedrock Edition of Minecraft";
+    homepage = "https://github.com/ink0rr/rgl";
+    changelog = "https://github.com/ink0rr/rgl/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      unfree
+      mit
+    ];
+    mainProgram = "rgl";
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    maintainers = with lib.maintainers; [ eveeifyeve ];
+  };
+})
