From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netlify-cli: add shell completions
Date: Fri, 24 Oct 2025 15:35:41 +0000
Message-ID: <455273.patch.c63d6d52fb93@nixpkgs.nixlore.dev>
In-Reply-To: <455273@nixpkgs.nixlore.dev>
References: <455273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455273/commits/c63d6d52fb93d1cd126ec34c2f009fa8b69781e2
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Available CLIs only install completions in $HOME and *rc files,
prompting the user interactively for some choices, so use a short script
using @pnpm/tabtab API to generate completion files directly.

Fixes https://github.com/NixOS/nixpkgs/issues/455005
---
 pkgs/by-name/ne/netlify-cli/package.nix | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netlify-cli/package.nix b/pkgs/by-name/ne/netlify-cli/package.nix
index cdb3a637e605..0f0c3a70e101 100644
--- a/pkgs/by-name/ne/netlify-cli/package.nix
+++ b/pkgs/by-name/ne/netlify-cli/package.nix
@@ -7,6 +7,7 @@
   nodejs,
   pkg-config,
   vips,
+  installShellFiles,
 }:
 
 buildNpmPackage rec {
@@ -22,17 +23,36 @@ buildNpmPackage rec {
 
   # Prevent postinstall script from running before package is built
   # See https://github.com/netlify/cli/blob/v23.9.2/scripts/postinstall.js#L70
-  # This currently breaks completions: https://github.com/NixOS/nixpkgs/issues/455005
   postPatch = ''
     touch .git
   '';
 
+  # Completions instalation CLI depends on an interactive user prompt for shell and confirmation
+  # Use @pnpm/tabtab API to generate them in separate files without trying to install them.
+  postInstall = ''
+    completer="$out/lib/node_modules/netlify-cli/dist/lib/completion/script.js"
+    chmod a+x "$completer"
+    node <<EOF
+    import { writeFile } from 'node:fs/promises';
+    import { getCompletionScript } from '@pnpm/tabtab';
+    const name = 'netlify';
+    const completer = '$completer';
+    await Promise.all(["bash", "zsh", "fish"].map(async shell =>
+      await writeFile('netlify.' + shell, await getCompletionScript({name, completer, shell}))
+    ));
+    EOF
+    installShellCompletion netlify.{bash,fish,zsh}
+  '';
+
   npmDepsHash = "sha256-itzEmCOBXxspGiwxt8t6di7/EuCo2Qkl5JVSkMfUemI=";
 
   inherit nodejs;
 
   buildInputs = [ vips ];
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
 
   passthru = {
     tests.test = callPackage ./test.nix { };
