From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffuf: 2.1.0 -> 2.2.1
Date: Mon, 17 Aug 2026 10:38:12 +0000
Message-ID: <553610.patch.06fc4babab54@nixpkgs.nixlore.dev>
In-Reply-To: <553610@nixpkgs.nixlore.dev>
References: <553610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553610/commits/06fc4babab547239057775eaf8e5dd44a160ce29
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ffuf/ffuf/releases/tag/v2.2.1
(cherry picked from commit fa7aee2fbbfab031b25dba6e0b7c4e1ee364c0db)
---
 pkgs/by-name/ff/ffuf/package.nix | 30 ++++++++++++++----------------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ff/ffuf/package.nix b/pkgs/by-name/ff/ffuf/package.nix
index aecd44015f42..6ee6b5defded 100644
--- a/pkgs/by-name/ff/ffuf/package.nix
+++ b/pkgs/by-name/ff/ffuf/package.nix
@@ -2,47 +2,45 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  fetchpatch,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "ffuf";
-  version = "2.1.0";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "ffuf";
     repo = "ffuf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+wcNqQHtB8yCLiJXMBxolCWsYZbBAsBGS1hs7j1lzUU=";
+    hash = "sha256-xN7FxxxIpkaGlfBgs0RwEPlzo/HLMfioC6MAMVP2su8=";
   };
 
   vendorHash = "sha256-SrC6Q7RKf+gwjJbxSZkWARw+kRtkwVv1UJshc/TkNdc=";
 
-  patches = [
-    # Fix CSV test, https://github.com/ffuf/ffuf/pull/731
-    (fetchpatch {
-      name = "fix-csv-test.patch";
-      url = "https://github.com/ffuf/ffuf/commit/7f2aae005ad73988a1fa13c1c33dab71f4ae5bbd.patch";
-      hash = "sha256-/v9shGICmsbFfEJe4qBkBHB9PVbBlrjY3uFmODxHu9M=";
-    })
-  ];
-
   ldflags = [
-    "-w"
     "-s"
+    "-X github.com/ffuf/ffuf/v${(lib.versions.major finalAttrs.version)}/pkg/ffuf.VERSION=${finalAttrs.version}"
+    "-X github.com/ffuf/ffuf/v${(lib.versions.major finalAttrs.version)}/pkg/ffuf.VERSION_APPENDIX="
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = "-V";
+
   meta = {
     description = "Tool for web fuzzing";
-    mainProgram = "ffuf";
     longDescription = ''
-      FFUF, or “Fuzz Faster you Fool” is an open source web fuzzing tool,
+      FFUF, or "Fuzz Faster you Fool" is an open source web fuzzing tool,
       intended for discovering elements and content within web applications
       or web servers.
     '';
     homepage = "https://github.com/ffuf/ffuf";
-    changelog = "https://github.com/ffuf/ffuf/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/ffuf/ffuf/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "ffuf";
   };
 })
