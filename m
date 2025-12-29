From: "Thea Heinen" <theinen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] irtt: init at 0.9.1
Date: Mon, 29 Dec 2025 11:50:16 +0000
Message-ID: <475015.patch.13040a66d704@nixpkgs.nixlore.dev>
In-Reply-To: <475015@nixpkgs.nixlore.dev>
References: <475015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475015/commits/13040a66d7040d7da971c11ecc384bd58a5a1e60
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e9b76630ab9cde2348c5ffb71183b60705f3bc6)
---
 pkgs/by-name/ir/irtt/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ir/irtt/package.nix

diff --git a/pkgs/by-name/ir/irtt/package.nix b/pkgs/by-name/ir/irtt/package.nix
new file mode 100644
index 000000000000..57db607f8ded
--- /dev/null
+++ b/pkgs/by-name/ir/irtt/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "irtt";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "heistp";
+    repo = "irtt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b0Od/KWV408PP/rPtqMr+lTyPXlxigLEU2/by6gjfxg=";
+  };
+
+  vendorHash = "sha256-Mxdvb1d44dag1/jKjSVAzqYBed/lylyamgwQwj9THl4=";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Measures round-trip time, one-way delay and other metrics using UDP";
+    homepage = "https://github.com/heistp/irtt";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.tsheinen ];
+    mainProgram = "irtt";
+    platforms = lib.platforms.linux;
+  };
+})
