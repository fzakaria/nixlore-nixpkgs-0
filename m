From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: declare binary source provenance
Date: Sat, 28 Nov 2026 07:52:27 +0000
Message-ID: <594483.patch.188d98670ad7@nixpkgs.nixlore.dev>
In-Reply-To: <594483@nixpkgs.nixlore.dev>
References: <594483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594483/commits/188d98670ad7f5510338e174e27043ef506cb440
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/applications/editors/vscode/vscode.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index bae96ba0a48a..cce08ecc309f 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -115,6 +115,11 @@ buildVscode {
       lib.replaceString "." "_" (lib.versions.majorMinor version)
     }";
     license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [
+      binaryNativeCode
+      binaryBytecode
+      obfuscatedCode
+    ];
     maintainers = with lib.maintainers; [
       eadwu
       bobby285271
