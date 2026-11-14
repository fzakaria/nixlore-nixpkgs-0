From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zircolite: 2.40.0 -> 4.7.1
Date: Sat, 14 Nov 2026 11:10:12 +0000
Message-ID: <588083.patch.fb080c71058a@nixpkgs.nixlore.dev>
In-Reply-To: <588083@nixpkgs.nixlore.dev>
References: <588083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588083/commits/fb080c71058a6f741fa95e587e1af1b58e2a3cef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wagga40/Zircolite/compare/v2.40.0...v4.7.1

Changelog: https://github.com/wagga40/Zircolite/releases/tag/v4.7.1
---
 pkgs/by-name/zi/zircolite/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/zi/zircolite/package.nix b/pkgs/by-name/zi/zircolite/package.nix
index ea71d675789e..878d43d752a3 100644
--- a/pkgs/by-name/zi/zircolite/package.nix
+++ b/pkgs/by-name/zi/zircolite/package.nix
@@ -7,21 +7,19 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "zircolite";
-  version = "2.40.0";
+  version = "4.7.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "wagga40";
     repo = "Zircolite";
-    tag = finalAttrs.version;
-    hash = "sha256-11jNd7Ids2aB+R+Hv6n8Wfm2hDuKCxC0EMZSBWJfDos=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BnWjlUJ+kL7KO3dsZ1gEUqhiv4ncbuf+nWiYzuFytrU=";
   };
 
   __darwinAllowLocalNetworking = true;
 
-  build-system = [
-    makeWrapper
-  ];
+  build-system = [ makeWrapper ];
 
   dependencies =
     with python3.pkgs;
@@ -56,10 +54,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "SIGMA-based detection tool for EVTX, Auditd, Sysmon and other logs";
-    mainProgram = "zircolite";
     homepage = "https://github.com/wagga40/Zircolite";
     changelog = "https://github.com/wagga40/Zircolite/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "zircolite";
   };
 })
