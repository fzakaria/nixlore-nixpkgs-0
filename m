From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] copilot-language-server: add meta.sourceProvenance
Date: Wed, 05 Aug 2026 05:06:01 +0000
Message-ID: <549390.patch.0e59e58eab05@nixpkgs.nixlore.dev>
In-Reply-To: <549390@nixpkgs.nixlore.dev>
References: <549390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549390/commits/0e59e58eab059ee25afe1b077311816ab7727683
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7216056a6f174cb730d71b315ff2fd7a69830245)
---
 pkgs/by-name/co/copilot-language-server/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
index 337854c59a03..25bd4aa57277 100644
--- a/pkgs/by-name/co/copilot-language-server/package.nix
+++ b/pkgs/by-name/co/copilot-language-server/package.nix
@@ -77,6 +77,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       shortName = "GitHub Copilot License";
       url = "https://github.com/customer-terms/github-copilot-product-specific-terms";
     };
+    sourceProvenance = with lib.sourceTypes; [
+      binaryNativeCode # prebuild directory
+      binaryBytecode # WASM files
+      obfuscatedCode # minified JavaScript
+    ];
     mainProgram = "copilot-language-server";
     platforms = [
       "x86_64-linux"
