From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eddie: add versionCheckHook
Date: Fri, 01 Aug 2025 23:09:20 +0000
Message-ID: <430240.patch.470e70b68225@nixpkgs.nixlore.dev>
In-Reply-To: <430240@nixpkgs.nixlore.dev>
References: <430240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430240/commits/470e70b68225d39828b9d1efb333d8653a0800c9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eddie/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ed/eddie/package.nix b/pkgs/by-name/ed/eddie/package.nix
index e0dc42e2bd32..6dd1b1b9aa2f 100644
--- a/pkgs/by-name/ed/eddie/package.nix
+++ b/pkgs/by-name/ed/eddie/package.nix
@@ -22,6 +22,8 @@
 
   mono,
 
+  versionCheckHook,
+
   eddie,
   testers,
 }:
@@ -124,6 +126,13 @@ buildDotnetModule (finalAttrs: {
       ''${makeWrapperArgs[@]}
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/eddie-cli";
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   passthru = {
     tests.version = testers.testVersion {
       package = eddie;
