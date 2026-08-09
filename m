From: "yaaaarn" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diskbloom: init at 0.1.0
Date: Sun, 09 Aug 2026 01:35:18 +0000
Message-ID: <550667.patch.d4fae58df13d@nixpkgs.nixlore.dev>
In-Reply-To: <550667@nixpkgs.nixlore.dev>
References: <550667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550667/commits/d4fae58df13d46bc8e4ae2a5d545b04895c54381
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diskbloom/package.nix | 41 +++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/di/diskbloom/package.nix

diff --git a/pkgs/by-name/di/diskbloom/package.nix b/pkgs/by-name/di/diskbloom/package.nix
new file mode 100644
index 000000000000..e99c1a36e649
--- /dev/null
+++ b/pkgs/by-name/di/diskbloom/package.nix
@@ -0,0 +1,41 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "diskbloom";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Zingzy";
+    repo = "diskbloom";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-199HhM20SPKN0swBetHXMdlf4l/FiUEdv/gttMQr39g=";
+  };
+
+  vendorHash = "sha256-gmq3rSjH+zyWG08l2xjNPiGpiEVB1r0xaoZySzrCGGo=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  meta = {
+    homepage = "https://github.com/Zingzy/diskbloom";
+    description = "A pastel treemap TUI that shows what's eating your disk";
+    platforms = lib.platforms.all;
+    license = lib.licenses.asl20;
+    mainProgram = "diskbloom";
+    maintainers = with lib.maintainers; [ yarn ];
+  };
+})
