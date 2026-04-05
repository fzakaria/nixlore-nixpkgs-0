From: =?utf-8?q?Ila=C3=AF_Deutel?= <root@ilai.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kibi: 0.3.2 -> 0.3.3
Date: Sun, 05 Apr 2026 01:26:15 +0000
Message-ID: <506824.patch.7a60c5a02e75@nixpkgs.nixlore.dev>
In-Reply-To: <506824@nixpkgs.nixlore.dev>
References: <506824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506824/commits/7a60c5a02e7590fec59feb60437bf92384115406
X-GitHub-Login: ilai-deutel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kibi/package.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ki/kibi/package.nix b/pkgs/by-name/ki/kibi/package.nix
index cf4ed5be7259..ff012895ef72 100644
--- a/pkgs/by-name/ki/kibi/package.nix
+++ b/pkgs/by-name/ki/kibi/package.nix
@@ -2,31 +2,40 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  nix-update-script,
   makeWrapper,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kibi";
-  version = "0.3.2";
+  version = "0.3.3";
 
-  cargoHash = "sha256-EOw4iE9MTZVL0vIgPHVr0dggtksS5b8IvrRykblF0vA=";
+  cargoHash = "sha256-lBBIEceZgxwoM2DoD+iFtlNdnO5LkvIf2/8CB2uPH3Y=";
 
   src = fetchFromGitHub {
     owner = "ilai-deutel";
     repo = "kibi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lakx3ZNj9HeLFdRVxYLUh8W6yHXpBXlguQjjFofWl/s=";
+    hash = "sha256-uGCtFS29XVrYXOHAeTT5QmYwCIQWg2SRmgw3CP5O0+c=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
 
+  passthru.updateScript = nix-update-script { };
+
   postInstall = ''
     install -Dm644 syntax.d/* -t $out/share/kibi/syntax.d
     install -Dm644 kibi.desktop -t $out/share/applications
-    install -Dm0644 assets/logo.svg $out/share/icons/hicolor/scalable/apps/kibi.svg
+    install -Dm644 assets/kibi.svg -t $out/share/icons/hicolor/scalable/apps
     wrapProgram $out/bin/kibi --prefix XDG_DATA_DIRS : "$out/share"
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = {
     description = "Text editor in ≤1024 lines of code, written in Rust";
     homepage = "https://github.com/ilai-deutel/kibi";
@@ -34,7 +43,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
       mit
     ];
-    maintainers = with lib.maintainers; [ robertodr ];
+    maintainers = with lib.maintainers; [
+      robertodr
+      ilai-deutel
+    ];
     mainProgram = "kibi";
   };
 })
