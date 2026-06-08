From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.pywebview: set sourceProvenance
Date: Mon, 08 Jun 2026 15:45:17 +0000
Message-ID: <529572.patch.87756b1bda38@nixpkgs.nixlore.dev>
In-Reply-To: <529572@nixpkgs.nixlore.dev>
References: <529572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529572/commits/87756b1bda385509d5262aaacdb5795d12a8237a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywebview/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
index 1a304686845d..22fbf6c7791e 100644
--- a/pkgs/development/python-modules/pywebview/default.nix
+++ b/pkgs/development/python-modules/pywebview/default.nix
@@ -54,5 +54,10 @@ buildPythonPackage rec {
     homepage = "https://github.com/r0x0r/pywebview";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ jojosch ];
+    # contains committed jar and dll files
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
   };
 }
