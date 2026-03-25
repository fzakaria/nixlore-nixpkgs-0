From: "Camilo Vera" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra-extensions.ghidra-mcp: init at 5.1.0
Date: Wed, 25 Mar 2026 20:44:44 +0000
Message-ID: <503500.patch.46ccbef7b14a@nixpkgs.nixlore.dev>
In-Reply-To: <503500@nixpkgs.nixlore.dev>
References: <503500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503500/commits/46ccbef7b14a2c00c0f5763fc053810b05c634b6
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/extensions.nix     |  2 ++
 .../ghidra/extensions/ghidra-mcp/default.nix  | 34 +++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/security/ghidra/extensions/ghidra-mcp/default.nix

diff --git a/pkgs/tools/security/ghidra/extensions.nix b/pkgs/tools/security/ghidra/extensions.nix
index 459977a4ba91..d402cbdcb801 100644
--- a/pkgs/tools/security/ghidra/extensions.nix
+++ b/pkgs/tools/security/ghidra/extensions.nix
@@ -21,6 +21,8 @@ lib.makeScope newScope (self: {
 
   ghidra-golanganalyzerextension = self.callPackage ./extensions/ghidra-golanganalyzerextension { };
 
+  ghidra-mcp = self.callPackage ./extensions/ghidra-mcp { };
+
   ghidraninja-ghidra-scripts = self.callPackage ./extensions/ghidraninja-ghidra-scripts { };
 
   gnudisassembler = self.callPackage ./extensions/gnudisassembler { inherit ghidra; };
diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-mcp/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-mcp/default.nix
new file mode 100644
index 000000000000..2ae9d143e093
--- /dev/null
+++ b/pkgs/tools/security/ghidra/extensions/ghidra-mcp/default.nix
@@ -0,0 +1,34 @@
+{
+  fetchFromGitHub,
+  ghidra,
+  lib,
+}:
+
+ghidra.buildGhidraExtension (finalAttrs: {
+  pname = "ghidra-mcp";
+  version = "5.1.0";
+
+  src = fetchFromGitHub {
+    owner = "bethington";
+    repo = "ghidra-mcp";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-L1NldAplskN/3pR0juHNLBcWB39TdhvQ0U82cAL7d18=";
+  };
+
+  postInstall = ''
+    # Upstream ships Module.manifest as simple key/value metadata.
+    # Ghidra expects either an empty manifest or directive-style entries.
+    : > "$out/lib/ghidra/Ghidra/Extensions/GhidraMCP/Module.manifest"
+  '';
+
+  meta = {
+    description = "Model Context Protocol extension for Ghidra";
+    homepage = "https://github.com/bethington/ghidra-mcp";
+    downloadPage = "https://github.com/bethington/ghidra-mcp/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/bethington/ghidra-mcp/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.caverav ];
+    platforms = ghidra.meta.platforms;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
