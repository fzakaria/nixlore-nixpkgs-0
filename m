From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] azure-cli: pass its python3 to extensions-manual.nix
Date: Thu, 08 Oct 2026 13:02:09 +0000
Message-ID: <571719.patch.7b9d67465e4f@nixpkgs.nixlore.dev>
In-Reply-To: <571719@nixpkgs.nixlore.dev>
References: <571719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571719/commits/7b9d67465e4fbe985a1aa0f04528622bbfe5a586
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise extensions-manual.nix receives the top-level python3, which
differs from the interpreter the extensions are built with when
azure-cli is overridden, breaking postInstall steps that refer to
python3.sitePackages.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/az/azure-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index 69a2d734ca9e..209b2d172a88 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -120,7 +120,7 @@ let
     name: ext: mkAzExtension (ext // { passthru.updateScript = [ ]; })
   ) (builtins.fromJSON (builtins.readFile ./extensions-generated.json));
   extensions-manual = callPackages ./extensions-manual.nix {
-    inherit mkAzExtension;
+    inherit mkAzExtension python3;
     python3Packages = python3.pkgs;
   };
   extensions = extensions-generated // extensions-manual;
