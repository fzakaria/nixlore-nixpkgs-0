From: "Nadja Yang" <git@njy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] todoist-ai: init at 7.11.2
Date: Mon, 02 Mar 2026 00:01:29 +0000
Message-ID: <495655.patch.73f257bbd20b@nixpkgs.nixlore.dev>
In-Reply-To: <495655@nixpkgs.nixlore.dev>
References: <495655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495655/commits/73f257bbd20b0c36a459f4f1aea51f08ccd732a3
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todoist-ai/package.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/to/todoist-ai/package.nix

diff --git a/pkgs/by-name/to/todoist-ai/package.nix b/pkgs/by-name/to/todoist-ai/package.nix
new file mode 100644
index 000000000000..5a44d77ece19
--- /dev/null
+++ b/pkgs/by-name/to/todoist-ai/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "todoist-ai";
+  version = "7.11.2";
+
+  src = fetchFromGitHub {
+    owner = "Doist";
+    repo = "todoist-ai";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WEJSVFduzeVEQ0LUOMu6hqYViixU/qSv/GSYLs98qNY=";
+  };
+
+  npmDepsHash = "sha256-fKxhiIaO3RTWUvr9d7GUz4MBjE1NM/qXxDpe5dUT7Rg=";
+  npmFlags = [ "--ignore-scripts" ];
+
+  buildPhase = ''
+    runHook preBuild
+    npx vite build
+    chmod +x dist/main.js dist/main-http.js
+    runHook postBuild
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Todoist AI tools and MCP server";
+    homepage = "https://github.com/Doist/todoist-ai";
+    license = lib.licenses.mit;
+    mainProgram = "todoist-ai";
+    maintainers = with lib.maintainers; [ nadja-y ];
+  };
+})
