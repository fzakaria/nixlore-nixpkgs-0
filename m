From: "Emin" <me@emin.chat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: preserve permissions of unpacked ASAR files
Date: Tue, 13 Oct 2026 07:15:46 +0000
Message-ID: <573515.patch.7ac19a64ea46@nixpkgs.nixlore.dev>
In-Reply-To: <573515@nixpkgs.nixlore.dev>
References: <573515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573515/commits/7ac19a64ea46a00132518dd78ffe2c22d9f6899b
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 67a664fce5c4..c501646269ec 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -414,6 +414,13 @@ stdenv.mkDerivation (
           packed="resources/app/node_modules.asar"
           unpacked="resources/app/node_modules"
           asar extract "$packed" "$unpacked"
+
+          # FIXME: drop this when `asar extract` preserves the mode of unpacked files in
+          # the archives Microsoft ships, fixes https://github.com/NixOS/nixpkgs/issues/573021
+          if [ -d "$packed.unpacked" ]; then
+            cp -a "$packed.unpacked/." "$unpacked/"
+          fi
+
           substituteInPlace $unpacked/@vscode/sudo-prompt/index.js \
             --replace-fail "/usr/bin/pkexec" "/run/wrappers/bin/pkexec" \
             --replace-fail "/bin/bash" "${bash}/bin/bash"
