From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] dvr-scan: remove redundant __structuredAttrs, use finalAttrs
Date: Thu, 08 Oct 2026 20:46:58 +0000
Message-ID: <571869.patch.7d8c579f179a@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/7d8c579f179ab1c194f50a7755395997846ce555
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dv/dvr-scan/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dv/dvr-scan/package.nix b/pkgs/by-name/dv/dvr-scan/package.nix
index 5dde8095b105..b0399cd5f89e 100644
--- a/pkgs/by-name/dv/dvr-scan/package.nix
+++ b/pkgs/by-name/dv/dvr-scan/package.nix
@@ -4,17 +4,15 @@
   fetchFromGitHub,
   writableTmpDirAsHomeHook,
 }:
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "dvr-scan";
   version = "1.8.2";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "Breakthrough";
     repo = "DVR-Scan";
-    tag = "v${version}-release";
+    tag = "v${finalAttrs.version}-release";
     hash = "sha256-+1liOZu8360aQlNwWaJXJQS/0POT9bTcIUkDg/v4lxU=";
   };
 
@@ -62,9 +60,9 @@ python3Packages.buildPythonApplication rec {
       Command-line application that automatically detects motion events in video files (e.g. security camera footage). DVR-Scan looks for areas in footage containing motion, and saves each event to a separate video clip. DVR-Scan is free and open-source software, and works on Windows, Linux, and Mac.
     '';
     homepage = "https://www.dvr-scan.com";
-    changelog = "https://github.com/Breakthrough/DVR-Scan/releases/tag/v${version}-release";
+    changelog = "https://github.com/Breakthrough/DVR-Scan/releases/tag/${finalAttrs.src.tag}";
     mainProgram = "dvr-scan";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ DataHearth ];
   };
-}
+})
