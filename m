From: "KristijanZic" <kristijan.zic@10x.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] red-table: init at 0.2.0
Date: Wed, 02 Sep 2026 13:02:31 +0000
Message-ID: <559133.patch.31946569f5ad@nixpkgs.nixlore.dev>
In-Reply-To: <559133@nixpkgs.nixlore.dev>
References: <559133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559133/commits/31946569f5ad9b2ea2906818db49c191e58717e2
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/red-table/package.nix | 56 +++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/re/red-table/package.nix

diff --git a/pkgs/by-name/re/red-table/package.nix b/pkgs/by-name/re/red-table/package.nix
new file mode 100644
index 000000000000..70b49c57f93a
--- /dev/null
+++ b/pkgs/by-name/re/red-table/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "red-table";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "volker-schukai";
+    repo = "red-table";
+    tag = finalAttrs.version;
+    hash = "sha256-wloknsKIfYd1DVJ81SWc3y6+AB0cZgr7MtcAek2TyfY=";
+  };
+
+  cargoHash = "sha256-6ALtsU9/sRVy05GSKIp8f6rCsaaojHE6T/Hp2xuQ5ic=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "red-table";
+    description = ''
+      Fast keyboard-driven terminal image browser for browsing,
+      comparing, and selecting large image collections
+    '';
+    longDescription = ''
+      red-table is a performance-first terminal image browser for large image collections.
+      It provides a searchable, scrollable thumbnail grid controlled entirely from the keyboard,
+      including arrow keys and Vim-style h, j, k, and l navigation.
+    '';
+    homepage = "https://github.com/volker-schukai/red-table";
+    downloadPage = "https://github.com/volker-schukai/red-table/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/volker-schukai/red-table/commits/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    identifiers = {
+      cpeParts = lib.meta.cpeFullVersionWithVendor "volker-schukai" finalAttrs.version;
+      purlParts = {
+        type = "github";
+        namespace = "volker-schukai";
+        name = "red-table";
+        version = finalAttrs.version;
+      };
+    };
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ KristijanZic ];
+  };
+})
