From: "Tomasz Feliksik" <tomasz.feliksik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-dotnettools.csharp: write install.Lock into $out
Date: Fri, 24 Jul 2026 13:17:57 +0000
Message-ID: <545237.patch.e71de6ec0a0e@nixpkgs.nixlore.dev>
In-Reply-To: <545237@nixpkgs.nixlore.dev>
References: <545237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545237/commits/e71de6ec0a0e9ab55b88b40dc6e2ee95cd7c1b06
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

roslyn-copilot's postFetch wrote install.Lock with a relative path, so the
marker never reached the output. fetchzip runs a package's postFetch with
cwd = $TMPDIR/unpack, which stripRoot has already emptied by moving the
payload to $out, so the file was created in the build tree and discarded
with it.

The extension's runtime-dependency installer treats a component as
installed only when <installPath>/install.Lock exists. Without it
.roslynCopilot is considered not-installed, so on activation the installer
tries to touch .roslynCopilot/install.Begin. On a read-only store
(mutableExtensionsDir = false) that fails with EROFS and the extension
reports that .NET debugging will not be enabled.

Writing the marker into $out changes the fetch output, hence the new hash.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 .../vscode/extensions/ms-dotnettools.csharp/default.nix     | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix
index abd222def11d..49aa69db8d0f 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix
@@ -38,9 +38,11 @@ let
   #       everyone to reuse.
   roslyn-copilot = fetchzip {
     url = "https://roslyn.blob.core.windows.net/releases/Microsoft.VisualStudio.Copilot.Roslyn.LanguageServer-18.3.72-alpha.zip";
-    hash = "sha256-Eh1XaF9eCN5saTrIf4NeZZKDeiEvrTo0m+vOiM5QZoI=";
+    hash = "sha256-vzowJOPp/VVeWkPihvWX2jvTrbFMZMtgX03eLezdanE=";
+    # Must be written to $out: fetchzip runs postFetch with cwd = $TMPDIR/unpack,
+    # which stripRoot has already emptied by moving the payload to $out.
     postFetch = ''
-      touch install.Lock
+      touch "$out/install.Lock"
     '';
   };
 in
