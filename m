From: "Malik" <abdelmalik.najhi@stud.hs-kempten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediawiki-mcp-server: init at 0.22.0
Date: Sun, 18 Oct 2026 16:08:32 +0000
Message-ID: <575651.patch.78e558a3a38f@nixpkgs.nixlore.dev>
In-Reply-To: <575651@nixpkgs.nixlore.dev>
References: <575651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575651/commits/78e558a3a38f5bacfce78e60a5aa737f5d0fab94
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../me/mediawiki-mcp-server/package.nix       | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/me/mediawiki-mcp-server/package.nix

diff --git a/pkgs/by-name/me/mediawiki-mcp-server/package.nix b/pkgs/by-name/me/mediawiki-mcp-server/package.nix
new file mode 100644
index 000000000000..ae30710d76ca
--- /dev/null
+++ b/pkgs/by-name/me/mediawiki-mcp-server/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  jq,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "mediawiki-mcp-server";
+  version = "0.22.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ProfessionalWiki";
+    repo = "MediaWiki-MCP-Server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0WV3J7yA33ajH5BtvX7uEndRUEnooJQU2oGiWYtKcbQ=";
+  };
+
+  nativeBuildInputs = [
+    jq # needed for preBuild
+  ];
+
+  # Drop the `prepare` lifecycle script: npm runs it automatically after
+  # `npm install` and it usually triggers a build/bundle step that
+  # reaches for paths outside the Nix store.
+  preBuild = ''
+    jq 'del(.scripts.prepare)' package.json > package.json.tmp
+    mv package.json.tmp package.json
+  '';
+
+  npmDepsHash = "sha256-+E2EUVlm3KmERFQnRb7XAvy6KgplmKcWqRUCeGuOG+o=";
+
+  npmBuildScript = "build";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Model Context Protocol server for MediaWiki";
+    homepage = "https://github.com/ProfessionalWiki/MediaWiki-MCP-Server";
+    changelog = "https://github.com/ProfessionalWiki/MediaWiki-MCP-Server/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ malik ];
+    mainProgram = "mediawiki-mcp-server";
+  };
+})
