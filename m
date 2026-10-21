From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] n8n-nodes-carbonejs: add withLibreOffice and a conversion test
Date: Wed, 21 Oct 2026 10:58:46 +0000
Message-ID: <576786.patch.98d90af0cbbb@nixpkgs.nixlore.dev>
In-Reply-To: <576786@nixpkgs.nixlore.dev>
References: <576786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576786/commits/98d90af0cbbb62e98099a17d64d42251b077c018
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

carbone's "convert to PDF" operation needs LibreOffice, but it cannot use
either binary nixpkgs ships as-is: it launches `soffice.bin` directly (to
avoid the oosplash parent, so SIGKILL propagates), which exits immediately
without the environment the wrapper sets up, and it drives that over a UNO
pipe from a python helper, while libreoffice.unwrapped.python is a plain
python3 with no UNO bindings on sys.path.

So far the only way to use the operation was to build both shims yourself and
put them on the PATH of whatever runs n8n. Build them here instead and hand
the directory to carbone's detectLibreOffice(), which takes a list of
directories to search. Nothing outside the package needs configuring:
services.n8n.customNodes = [ pkgs.n8n-nodes-carbonejs ] is enough.

Off by default, since LibreOffice takes the closure from ~230MiB to ~2.6GiB
and every other operation works without it.

Also add a passthru test that converts html to PDF and checks the result
really is one. Nothing exercised conversion before, which is why the
unohelper.absolutize breakage fixed in 1.3.1 went unnoticed for so long.

Assisted-by: Claude Code (Claude Opus 5, claude-opus-5)
Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_014x8tmrat1qQPbwUYJ6Frh6
---
 .../n8/n8n-nodes-carbonejs/package.nix        | 37 ++++++++++++++++++-
 .../tests/pdf-conversion.nix                  | 37 +++++++++++++++++++
 2 files changed, 73 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/n8/n8n-nodes-carbonejs/tests/pdf-conversion.nix

diff --git a/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix b/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix
index dba7c8bd12b0..61751b348c29 100644
--- a/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix
+++ b/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix
@@ -4,8 +4,32 @@
   fetchFromGitHub,
   nix-update-script,
   n8n,
+  callPackage,
+  symlinkJoin,
+  writeShellScriptBin,
+  libreoffice,
+  # Off by default: LibreOffice takes the closure from ~230MiB to ~2.6GiB, and
+  # only the "convert to PDF" operation needs it.
+  withLibreOffice ? false,
 }:
 
+let
+  loProgram = "${libreoffice}/lib/libreoffice/program";
+
+  libreofficeForCarbone = symlinkJoin {
+    name = "carbone-libreoffice";
+    paths = [
+      # The bare soffice.bin exits immediately, it needs the runtime environment the wrapper sets up.
+      (writeShellScriptBin "soffice.bin" ''exec ${libreoffice}/bin/soffice "$@"'')
+      # libreoffice.unwrapped.python is a plain python3, so bootstrap it to make `import uno` resolve.
+      (writeShellScriptBin "python3" ''
+        export PYTHONPATH=${loProgram}''${PYTHONPATH:+:$PYTHONPATH}
+        export URE_BOOTSTRAP=vnd.sun.star.pathname:${loProgram}/fundamentalrc
+        exec ${libreoffice.unwrapped.python}/bin/python3 "$@"
+      '')
+    ];
+  };
+in
 buildNpmPackage (finalAttrs: {
   pname = "n8n-nodes-carbonejs";
   version = "1.3.1";
@@ -19,7 +43,18 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = lib.fakeHash;
 
-  passthru.updateScript = nix-update-script { };
+  # carbone looks for `soffice.bin` and a `python3` beside it in the directories
+  # handed to detectLibreOffice(), which is called with none.
+  postInstall = lib.optionalString withLibreOffice ''
+    substituteInPlace $out/lib/node_modules/n8n-nodes-carbonejs/node_modules/carbone/lib/converter.js \
+      --replace-fail "detectLibreOffice();" \
+        "detectLibreOffice(['${libreofficeForCarbone}/bin']);"
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.pdf-conversion = callPackage ./tests/pdf-conversion.nix { };
+  };
 
   meta = {
     inherit (n8n.meta) platforms;
diff --git a/pkgs/by-name/n8/n8n-nodes-carbonejs/tests/pdf-conversion.nix b/pkgs/by-name/n8/n8n-nodes-carbonejs/tests/pdf-conversion.nix
new file mode 100644
index 000000000000..bc78cc731116
--- /dev/null
+++ b/pkgs/by-name/n8/n8n-nodes-carbonejs/tests/pdf-conversion.nix
@@ -0,0 +1,37 @@
+{
+  runCommand,
+  writeText,
+  nodejs,
+  n8n-nodes-carbonejs,
+}:
+
+let
+  withLibreOffice = n8n-nodes-carbonejs.override { withLibreOffice = true; };
+
+  convert = writeText "convert.js" ''
+    const carbone = require("${withLibreOffice}/lib/node_modules/n8n-nodes-carbonejs/node_modules/carbone");
+    const html = Buffer.from("<html><body><h1>carbone</h1></body></html>");
+    carbone.convert(html, { extension: "html", convertTo: "pdf" }, (err, pdf) => {
+      if (err) {
+        console.error("conversion failed:", err.message || err);
+        process.exit(1);
+      }
+      const magic = pdf.subarray(0, 5).toString();
+      if (magic !== "%PDF-") {
+        console.error("not a PDF, got " + JSON.stringify(magic));
+        process.exit(1);
+      }
+      console.log("converted html to a " + pdf.length + " byte PDF");
+      process.exit(0);
+    });
+  '';
+in
+runCommand "n8n-nodes-carbonejs-pdf-conversion"
+  {
+    nativeBuildInputs = [ nodejs ];
+  }
+  ''
+    export HOME="$TMPDIR"
+    node ${convert}
+    touch $out
+  ''
