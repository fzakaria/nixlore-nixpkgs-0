From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] systemd-lsp: modernize
Date: Thu, 17 Sep 2026 18:22:53 +0000
Message-ID: <564307.patch.94d6623a5fb5@nixpkgs.nixlore.dev>
In-Reply-To: <564307@nixpkgs.nixlore.dev>
References: <564307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564307/commits/94d6623a5fb5d71a904772a5968669f52211d278
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Set __structuredAttrs
* Add installCheckPhase
* Add meta.platforms
---
 pkgs/by-name/sy/systemd-lsp/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/sy/systemd-lsp/package.nix b/pkgs/by-name/sy/systemd-lsp/package.nix
index 9be9900f7114..1e5b9c268816 100644
--- a/pkgs/by-name/sy/systemd-lsp/package.nix
+++ b/pkgs/by-name/sy/systemd-lsp/package.nix
@@ -10,6 +10,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "systemd-lsp";
   version = "2026.08.03";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "JFryy";
     repo = "systemd-lsp";
@@ -25,6 +27,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-2+JTKSzreTmdUiv++WaG8kVV2hXDn6qeY9Cp7n51MP4=";
 
+  doInstallCheck = true;
+  # Avoid versionCheckHook because upstream names tags differently from the version.
+  installCheckPhase = ''
+    runHook preInstallCheck
+    "$out/bin/${finalAttrs.meta.mainProgram}" --help
+    runHook postInstallCheck
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -33,5 +43,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mahyarmirrashed ];
     mainProgram = "systemd-lsp";
+    platforms = with lib.platforms; unix ++ windows;
   };
 })
