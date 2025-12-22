From: "Malik" <abdelmalik.najhi@stud.hs-kempten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perplexity-mcp: init at 0-unstable-2025-12-19
Date: Mon, 22 Dec 2025 15:21:53 +0000
Message-ID: <473321.patch.5b02a7b06d76@nixpkgs.nixlore.dev>
In-Reply-To: <473321@nixpkgs.nixlore.dev>
References: <473321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473321/commits/5b02a7b06d768558aa6766d431eeea497f24afd3
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perplexity-mcp/package.nix | 37 ++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/pe/perplexity-mcp/package.nix

diff --git a/pkgs/by-name/pe/perplexity-mcp/package.nix b/pkgs/by-name/pe/perplexity-mcp/package.nix
new file mode 100644
index 000000000000..6af3a0585db3
--- /dev/null
+++ b/pkgs/by-name/pe/perplexity-mcp/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "perplexity-mcp";
+  version = "0-unstable-2025-12-19";
+
+  src = fetchFromGitHub {
+    owner = "perplexityai";
+    repo = "modelcontextprotocol";
+    rev = "29dddc491b5853d8be66aac9e0ffdce105aa7f07";
+    hash = "sha256-GBA4NPGf6fbj8DJ6Cke4DD03jMe3Ts6uGu2PoLhOaUg=";
+  };
+
+  npmDepsHash = "sha256-aAIH/z/5BSbLYmAc7ZyPEIoblLdHlncp8uFGFDebots=";
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version=branch"
+      ];
+    };
+  };
+
+  meta = {
+    description = "The official MCP server implementation for the Perplexity API Platform";
+    homepage = "https://github.com/perplexityai/modelcontextprotocol";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ malik ];
+    mainProgram = "perplexity-mcp";
+    platforms = lib.platforms.all;
+  };
+})
