From: "Sinclair Mosley" <sinclairjmosley@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] gemini-cli: fix ripgrep path
Date: Fri, 30 Jan 2026 17:09:18 +0000
Message-ID: <485405.patch.58790ca24446@nixpkgs.nixlore.dev>
In-Reply-To: <485405@nixpkgs.nixlore.dev>
References: <485405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485405/commits/58790ca24446e28fd4122894fad727020f4815c6
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, this package relied on `ensureRgPath()` to locate a bundled
`ripgrep` binary. This caused runtime failures in the `SearchText` tool
on NixOS (specifically observed on aarch64-linux), as the bundled binary is
dynamically linked and lacks required libraries.

This change substitutes `gemini-cli`'s internal binary resolution (`ensureRgPath()`) with the absolute path to `ripgrep`'s binary in the Nix store .

(cherry picked from commit 6c1a7d4d0a2a5ff8f3a9061b4c3fae8d76a1eab9)
---
 pkgs/by-name/ge/gemini-cli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index 072560c01c51..444b62acaa4d 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -50,6 +50,10 @@ buildNpmPackage (finalAttrs: {
     # Remove node-pty dependency from packages/core/package.json
     ${jq}/bin/jq 'del(.optionalDependencies."node-pty")' packages/core/package.json > packages/core/package.json.tmp && mv packages/core/package.json.tmp packages/core/package.json
 
+    # Fix ripgrep path for SearchText; ensureRgPath() on its own may return the path to a dynamically-linked ripgrep binary without required libraries
+    substituteInPlace packages/core/src/tools/ripGrep.ts \
+      --replace-fail "await ensureRgPath();" "'${lib.getExe ripgrep}';"
+
     # Ideal method to disable auto-update
     sed -i '/disableAutoUpdate: {/,/}/ s/default: false/default: true/' packages/cli/src/config/settingsSchema.ts
 
