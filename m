From: "Sami Liedes" <sami.liedes@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: preserve executability for unpacked files in asar (Resolves #573021)
Date: Mon, 12 Oct 2026 00:17:02 +0000
Message-ID: <573022.patch.5afda13aeb78@nixpkgs.nixlore.dev>
In-Reply-To: <573022@nixpkgs.nixlore.dev>
References: <573022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573022/commits/5afda13aeb786ec0429f2d2d36ff601741d46378
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT, automatic model selection
---
 pkgs/applications/editors/vscode/generic.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 67a664fce5c4..6d53cc8cad51 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -414,6 +414,22 @@ stdenv.mkDerivation (
           packed="resources/app/node_modules.asar"
           unpacked="resources/app/node_modules"
           asar extract "$packed" "$unpacked"
+        ''
+        # asar does not preserve executable permissions for files marked as unpacked
+        + ''
+          if [ -d "resources/app/node_modules.asar.unpacked" ]; then
+            original="resources/app/node_modules.asar.unpacked"
+
+            find "$original" -type f -perm /111 -print0 |
+              while IFS= read -r -d ''' src; do
+                rel="''${src#"$original"/}"
+                dst="$unpacked/$rel"
+                test -f "$dst" || exit 1
+                chmod --reference="$src" "$dst"
+              done
+          fi
+        ''
+        + ''
           substituteInPlace $unpacked/@vscode/sudo-prompt/index.js \
             --replace-fail "/usr/bin/pkexec" "/run/wrappers/bin/pkexec" \
             --replace-fail "/bin/bash" "${bash}/bin/bash"
