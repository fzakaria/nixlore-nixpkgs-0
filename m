From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-ninja: install man page
Date: Tue, 06 Oct 2026 05:18:12 +0000
Message-ID: <570763.patch.fd0e389fe306@nixpkgs.nixlore.dev>
In-Reply-To: <570763@nixpkgs.nixlore.dev>
References: <570763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570763/commits/fd0e389fe3065b98f695f8d617bd123e90d141a8
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/xd/xdg-ninja/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xd/xdg-ninja/package.nix b/pkgs/by-name/xd/xdg-ninja/package.nix
index 66c24ea6486b..f72e6d18d208 100644
--- a/pkgs/by-name/xd/xdg-ninja/package.nix
+++ b/pkgs/by-name/xd/xdg-ninja/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchFromGitHub,
   makeWrapper,
+  installShellFiles,
   jq,
   glow,
   nix-update-script,
@@ -19,7 +20,10 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-VNYZ9WKspAL2mUb1SDuGxv1MhOCBya7eEMJmy5H99xU=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -36,6 +40,8 @@ stdenvNoCC.mkDerivation {
           jq
         ]
       }"
+
+    installManPage man/xdg-ninja.1
     runHook postInstall
   '';
 
