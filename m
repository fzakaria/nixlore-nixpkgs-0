From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csso-cli: init at 4.0.2
Date: Thu, 15 Jan 2026 18:22:28 +0000
Message-ID: <480441.patch.7b833cae6a7f@nixpkgs.nixlore.dev>
In-Reply-To: <480441@nixpkgs.nixlore.dev>
References: <480441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480441/commits/7b833cae6a7fdeaad2a0a73a546b6e166239fcbb
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csso-cli/package.nix | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/cs/csso-cli/package.nix

diff --git a/pkgs/by-name/cs/csso-cli/package.nix b/pkgs/by-name/cs/csso-cli/package.nix
new file mode 100644
index 000000000000..45ef023cbe9c
--- /dev/null
+++ b/pkgs/by-name/cs/csso-cli/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "csso-cli";
+  version = "4.0.2";
+
+  src = fetchFromGitHub {
+    owner = "css";
+    repo = "csso";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uPjRSBOFEl55gyObKEZMXGQ6eaQ3tBB48k5JgLGrbTw=";
+  };
+
+  npmDepsHash = "sha256-rGqj1vCswUfAQwM1Lk1qCWgUfzeefBONHeEn0NusOoc=";
+
+  dontNpmBuild = true;
+
+  meta = {
+    description = "Command line interface for CSSO, a CSS minifier with structural optimizations";
+    homepage = "https://github.com/css/csso-cli";
+    changelog = "https://github.com/css/csso-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "csso";
+    maintainers = with lib.maintainers; [ ners ];
+  };
+})
