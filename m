From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] verapdf: run versionCheckHook
Date: Thu, 28 May 2026 01:34:38 +0000
Message-ID: <525083.patch.26942a46f361@nixpkgs.nixlore.dev>
In-Reply-To: <525083@nixpkgs.nixlore.dev>
References: <525083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525083/commits/26942a46f36123e609d4cee4270b54d8f86c266d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verapdf/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/ve/verapdf/package.nix b/pkgs/by-name/ve/verapdf/package.nix
index 3f47924cd2f5..3a849132d0f5 100644
--- a/pkgs/by-name/ve/verapdf/package.nix
+++ b/pkgs/by-name/ve/verapdf/package.nix
@@ -7,6 +7,7 @@
   makeDesktopItem,
   copyDesktopItems,
   jre,
+  versionCheckHook,
 }:
 maven.buildMavenPackage rec {
   pname = "verapdf";
@@ -74,6 +75,18 @@ maven.buildMavenPackage rec {
     })
   ];
 
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgram = "${placeholder "out"}/bin/verapdf";
+
+  preVersionCheck = ''
+    version=${lib.versions.majorMinor version}.0
+  '';
+
   meta = {
     changelog = "https://github.com/veraPDF/veraPDF-library/blob/${src.tag}/RELEASENOTES.md";
     description = "Command line and GUI industry supported PDF/A and PDF/UA Validation";
