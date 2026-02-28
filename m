From: "caverav" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghidra-extensions.ghidramcp: init at 1.4
Date: Sat, 28 Feb 2026 21:58:33 +0000
Message-ID: <495321.patch.31b663d9ea7c@nixpkgs.nixlore.dev>
In-Reply-To: <495321@nixpkgs.nixlore.dev>
References: <495321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495321/commits/31b663d9ea7c13026197f7f8e3b6a54cf853c6bd
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package LaurieWired GhidraMCP as a Ghidra extension in ghidra-extensions.

Upstream release notes:
https://github.com/LaurieWired/GhidraMCP/releases/tag/1.4
---
 pkgs/tools/security/ghidra/extensions.nix     |  2 +
 .../ghidra/extensions/ghidramcp/default.nix   | 53 +++++++++++++++++++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/tools/security/ghidra/extensions/ghidramcp/default.nix

diff --git a/pkgs/tools/security/ghidra/extensions.nix b/pkgs/tools/security/ghidra/extensions.nix
index 459977a4ba91..c0814494813a 100644
--- a/pkgs/tools/security/ghidra/extensions.nix
+++ b/pkgs/tools/security/ghidra/extensions.nix
@@ -21,6 +21,8 @@ lib.makeScope newScope (self: {
 
   ghidra-golanganalyzerextension = self.callPackage ./extensions/ghidra-golanganalyzerextension { };
 
+  ghidramcp = self.callPackage ./extensions/ghidramcp { };
+
   ghidraninja-ghidra-scripts = self.callPackage ./extensions/ghidraninja-ghidra-scripts { };
 
   gnudisassembler = self.callPackage ./extensions/gnudisassembler { inherit ghidra; };
diff --git a/pkgs/tools/security/ghidra/extensions/ghidramcp/default.nix b/pkgs/tools/security/ghidra/extensions/ghidramcp/default.nix
new file mode 100644
index 000000000000..e5e8352f1aab
--- /dev/null
+++ b/pkgs/tools/security/ghidra/extensions/ghidramcp/default.nix
@@ -0,0 +1,53 @@
+{
+  fetchurl,
+  ghidra,
+  lib,
+  stdenvNoCC,
+  unzip,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ghidramcp";
+  version = "1.4";
+
+  src = fetchurl {
+    url = "https://github.com/LaurieWired/GhidraMCP/releases/download/${finalAttrs.version}/GhidraMCP-release-1-4.zip";
+    hash = "sha256-uBylJA/d5X6k6JkXDc2f3ubtKSRigMdCY6UJv8/H5zQ=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    releaseDir="$(mktemp -d)"
+    unzip -q "$src" -d "$releaseDir"
+
+    extensionZip="$(find "$releaseDir" -type f -name 'GhidraMCP-*.zip' | head -n1)"
+    if [ -z "$extensionZip" ]; then
+      echo "Failed to locate GhidraMCP extension zip in release archive" >&2
+      exit 1
+    fi
+
+    mkdir -p "$out/lib/ghidra/Ghidra/Extensions"
+    unzip -q "$extensionZip" -d "$out/lib/ghidra/Ghidra/Extensions"
+
+    # Prevent attempted creation of plugin lock files in the Nix store.
+    for i in "$out"/lib/ghidra/Ghidra/Extensions/*; do
+      touch "$i/.dbDirLock"
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Model Context Protocol extension for Ghidra";
+    homepage = "https://github.com/LaurieWired/GhidraMCP";
+    downloadPage = "https://github.com/LaurieWired/GhidraMCP/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/LaurieWired/GhidraMCP/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.caverav ];
+    platforms = ghidra.meta.platforms;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+  };
+})
