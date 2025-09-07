From: "maxicode2" <65052855+maxicode2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] applesauce: init at 0.5.19
Date: Sun, 07 Sep 2025 17:53:53 +0000
Message-ID: <441001.patch.829cc555dcfb@nixpkgs.nixlore.dev>
In-Reply-To: <441001@nixpkgs.nixlore.dev>
References: <441001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441001/commits/829cc555dcfbc43599d2068fab45ea8b6c34e40b
X-GitHub-Login: maxicode2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/applesauce/package.nix | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ap/applesauce/package.nix

diff --git a/pkgs/by-name/ap/applesauce/package.nix b/pkgs/by-name/ap/applesauce/package.nix
new file mode 100644
index 000000000000..0351a00a2919
--- /dev/null
+++ b/pkgs/by-name/ap/applesauce/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "applesauce";
+  version = "0.5.19";
+
+  src = fetchFromGitHub {
+    owner = "Dr-Emann";
+    repo = "applesauce";
+    tag = "applesauce-cli-v${finalAttrs.version}";
+    hash = "sha256-OJZOB7h3qFkaCaPi+EJxIFX8q/Q38vtI0CmDK4PMD1g=";
+  };
+
+  cargoHash = "sha256-gQQpvS2LtlDBXjTqQvSUCXv5UCiQm1kiS/yPcG5KGxY=";
+
+  meta = {
+    description = "Transparent compression for Apple File System Compression (AFSC)";
+    homepage = "https://github.com/Dr-Emann/applesauce";
+    changelog = "https://github.com/Dr-Emann/applesauce/releases/tag/applesauce-cli-v${finalAttrs.version}";
+    license = with lib.licenses; [
+      gpl3Plus
+    ];
+    maintainers = with lib.maintainers; [
+      maxicode
+    ];
+    mainProgram = "applesauce";
+    platforms = lib.platforms.darwin;
+  };
+})
