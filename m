From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Mon, 13 Apr 2026 10:40:03 +0000
Message-ID: <482821.c4235745739@nixpkgs.nixlore.dev>
In-Reply-To: <482821@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4235745739
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cavebatsofware Sorry for the late reply, and great work.

Tried testing this on Darwin with the following hook patch:

```patch
diff --git a/pkgs/applications/editors/vscode/extensions/verify-vsix-signature-setup-hook.sh b/pkgs/applications/editors/vscode/extensions/verify-vsix-signature-setup-hook.sh
index dd38a4ccea69..f693c23b02f8 100644
--- a/pkgs/applications/editors/vscode/extensions/verify-vsix-signature-setup-hook.sh
+++ b/pkgs/applications/editors/vscode/extensions/verify-vsix-signature-setup-hook.sh
@@ -14,7 +14,14 @@ _verifyVsixSignaturePreUnpack() {
         return 0
     fi
 
-    local vsceSign="@vscode@/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign"
+    local vsceSign
+    if [[ -d "@vscode@/Applications" ]]; then
+        # macOS .app bundle layout
+        vsceSign="@vscode@/Applications/Visual Studio Code.app/Contents/Resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign"
+    else
+        # Linux layout
+        vsceSign="@vscode@/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign"
+    fi
 
     if [[ ! -x "$vsceSign" ]]; then
         echo "WARNING: vsce-sign not found at $vsceSign - signature verification skipped" >&2
```

The signature process works fine, but only on Darwin systems with disabled sandbox - `relaxed` and `enabled` would require more work.
