From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Mon, 13 Apr 2026 16:04:24 +0000
Message-ID: <482821.c4237849714@nixpkgs.nixlore.dev>
In-Reply-To: <482821@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4237849714
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for taking a look at this and catching this issue on Darwin. I will fix this and confirm it works on a local mac with relaxed or enabled sandbox.
________________________________
From: Matteo Pacini ***@***.***>
Sent: Monday, April 13, 2026 6:40 AM
To: NixOS/nixpkgs ***@***.***>
Cc: Grant DeFayette ***@***.***>; Mention ***@***.***>
Subject: Re: [NixOS/nixpkgs] vscode-extensions: add optional Marketplace signature verification (PR #482821)

[https://avatars.githubusercontent.com/u/3139724?s=20&v=4]matteo-pacini left a comment (NixOS/nixpkgs#482821)<https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4235745739>

@cavebatsofware<https://github.com/cavebatsofware> Sorry for the late reply, and great work.

Tried testing this on Darwin with the following hook patch:

diff --git a/pkgs/applications/editors/vscode/extensions/verify-vsix-signature-setup-hook.sh b/pkgs/applications/editors/vscode/extensions/verify-vsix-signature-setup-hook.sh
index dd38a4ccea69..f693c23b02f8 100644
--- a/pkgs/applications/editors/vscode/extensions/verify-vsix-signature-setup-hook.sh
+++ b/pkgs/applications/editors/vscode/extensions/verify-vsix-signature-setup-hook.sh
@@ -14,7 +14,14 @@ _verifyVsixSignaturePreUnpack() {
         return 0
     fi

-    local ***@***.***@***@***.***/vsce-sign/bin/vsce-sign"
+    local vsceSign
+    if [[ -d ***@***.***@/Applications" ]]; then
+        # macOS .app bundle layout
+        ***@***.***@/Applications/Visual Studio ***@***.***/vsce-sign/bin/vsce-sign"
+    else
+        # Linux layout
+        ***@***.***@***@***.***/vsce-sign/bin/vsce-sign"
+    fi

     if [[ ! -x "$vsceSign" ]]; then
         echo "WARNING: vsce-sign not found at $vsceSign - signature verification skipped" >&2

The signature process works fine, but only on Darwin systems with disabled sandbox - relaxed and enabled would require more work.

—
Reply to this email directly, view it on GitHub<https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4235745739>, or unsubscribe<https://github.com/notifications/unsubscribe-auth/AAEH3FJ7BXTSVAKTEAT7GLT4VS7ZTAVCNFSM6AAAAACSTBGWC6VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHM2DEMZVG42DKNZTHE>.
You are receiving this because you were mentioned.Message ID: ***@***.***>
