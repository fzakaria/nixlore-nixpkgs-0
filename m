From: "AsciiMoth" <ascii@moth.contact>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] version-cli: switch from using rec
Date: Thu, 02 Oct 2025 12:02:06 +0000
Message-ID: <447980.patch.4fa47ab880a2@nixpkgs.nixlore.dev>
In-Reply-To: <447980@nixpkgs.nixlore.dev>
References: <447980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447980/commits/4fa47ab880a2dbb4567bb6a89a8e96529fa451bf
X-GitHub-Login: asciimoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/version-cli/package.nix | 56 ++++++++++++++-----------
 1 file changed, 31 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ve/version-cli/package.nix b/pkgs/by-name/ve/version-cli/package.nix
index 5973c28c84b3..8e250a39e1a8 100644
--- a/pkgs/by-name/ve/version-cli/package.nix
+++ b/pkgs/by-name/ve/version-cli/package.nix
@@ -4,33 +4,39 @@
   fetchFromGitHub,
   installShellFiles,
 }:
-buildGoModule rec {
-  pname = "version-cli";
-  version = "0.1.0";
+buildGoModule (
+  finalAttrs:
+  let
+    ver = "0.1.0";
+  in
+  {
+    pname = "version-cli";
+    version = ver;
 
-  src = fetchFromGitHub {
-    owner = "asciimoth";
-    repo = "version";
-    rev = "v${version}";
-    hash = "sha256-TOmShw4nRyTWv2F0/p9X5WHjLSUz/dYCkp6/+NrILGo=";
-  };
+    src = fetchFromGitHub {
+      owner = "asciimoth";
+      repo = "version";
+      rev = "v${ver}";
+      hash = "sha256-TOmShw4nRyTWv2F0/p9X5WHjLSUz/dYCkp6/+NrILGo=";
+    };
 
-  vendorHash = "sha256-TGrtVY1ut76K2J/dpt3OvuXaOkAAnxFTYVl1aTii+AI=";
+    vendorHash = "sha256-TGrtVY1ut76K2J/dpt3OvuXaOkAAnxFTYVl1aTii+AI=";
 
-  nativeBuildInputs = [ installShellFiles ];
+    nativeBuildInputs = [ installShellFiles ];
 
-  postInstall = ''
-    installManPage man/version.1
-  '';
+    postInstall = ''
+      installManPage man/version.1
+    '';
 
-  meta = {
-    description = "Multi-source semantic version management tool";
-    homepage = "https://github.com/asciimoth/version";
-    maintainers = with lib.maintainers; [ asciimoth ];
-    license = with lib.licenses; [
-      mit
-      asl20
-    ];
-    mainProgram = "version";
-  };
-}
+    meta = {
+      description = "Multi-source semantic version management tool";
+      homepage = "https://github.com/asciimoth/version";
+      maintainers = with lib.maintainers; [ asciimoth ];
+      license = with lib.licenses; [
+        mit
+        asl20
+      ];
+      mainProgram = "version";
+    };
+  }
+)
