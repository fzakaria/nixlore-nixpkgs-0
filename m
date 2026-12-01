From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.kestra: unbreak on darwin
Date: Tue, 01 Dec 2026 08:58:15 +0000
Message-ID: <596021.patch.e36031e35cc7@nixpkgs.nixlore.dev>
In-Reply-To: <596021@nixpkgs.nixlore.dev>
References: <596021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596021/commits/e36031e35cc714ce73f12f0a2306528a85f8f443
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/development/python-modules/kestra/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/kestra/default.nix b/pkgs/development/python-modules/kestra/default.nix
index 65b89f124bb2..e19d81316de2 100644
--- a/pkgs/development/python-modules/kestra/default.nix
+++ b/pkgs/development/python-modules/kestra/default.nix
@@ -15,7 +15,6 @@
   pytest-mock,
   pytestCheckHook,
   requests-mock,
-  stdenv, # for meta.broken
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -57,7 +56,5 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/kestra-io/libs";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ DataHearth ];
-    # last successful hydra build on darwin was in 2025
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
