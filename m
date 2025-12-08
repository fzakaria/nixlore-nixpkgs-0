From: "Scott Edlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stc-cli: add -version
Date: Mon, 08 Dec 2025 08:31:53 +0000
Message-ID: <468909.patch.34dd0d96a591@nixpkgs.nixlore.dev>
In-Reply-To: <468909@nixpkgs.nixlore.dev>
References: <468909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468909/commits/34dd0d96a591e5950c53dd1320dfe3d64e635042
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stc-cli/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stc-cli/package.nix b/pkgs/by-name/st/stc-cli/package.nix
index 19e76087c588..b4472c2ebc27 100644
--- a/pkgs/by-name/st/stc-cli/package.nix
+++ b/pkgs/by-name/st/stc-cli/package.nix
@@ -1,7 +1,8 @@
 {
-  lib,
   buildGoModule,
   fetchFromGitHub,
+  lib,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -17,6 +18,12 @@ buildGoModule rec {
 
   vendorHash = "sha256-qLpWXikTr+vB2bIw2EqnoJ0uOxUc/qc6SdGEJQXwmTQ=";
 
+  ldflags = [ "-X main.GitTag=${version}" ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+
   meta = {
     description = "Syncthing CLI Tool";
     homepage = "https://github.com/tenox7/stc";
