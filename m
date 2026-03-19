From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xre: init at 0.1.1
Date: Thu, 19 Mar 2026 20:40:10 +0000
Message-ID: <501408.patch.fded9fc8c85e@nixpkgs.nixlore.dev>
In-Reply-To: <501408@nixpkgs.nixlore.dev>
References: <501408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501408/commits/fded9fc8c85ea7efe61700a3369cc125e89ab6c8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wfxr/xre
---
 pkgs/by-name/xr/xre/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/xr/xre/package.nix

diff --git a/pkgs/by-name/xr/xre/package.nix b/pkgs/by-name/xr/xre/package.nix
new file mode 100644
index 000000000000..57e7891f245e
--- /dev/null
+++ b/pkgs/by-name/xr/xre/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "xre";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "wfxr";
+    repo = "xre";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-auK7A99QdIJehj0tsM2WH/QEcNktZddoG86zwXD4g4Q=";
+  };
+
+  cargoHash = "sha256-ZgPMMUc5nGJMDY3q3n+37Nv0kjRIARooHG2RxWI3o88=";
+
+  meta = {
+    description = "Fast regex extraction tool with pattern matching, replacement, and configurable sorting";
+    homepage = "https://github.com/wfxr/xre";
+    changelog = "https://github.com/wfxr/xre/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ doronbehar ];
+    mainProgram = "xre";
+  };
+})
