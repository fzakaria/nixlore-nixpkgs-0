From: "Rolando Cobis" <cobiscalleja@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yq-go: 4.53.3 -> 4.54.1
Date: Thu, 01 Oct 2026 16:53:01 +0000
Message-ID: <569091.patch.7434a70c7c97@nixpkgs.nixlore.dev>
In-Reply-To: <569091@nixpkgs.nixlore.dev>
References: <569091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569091/commits/7434a70c7c97c5f1167ac8c1de3cf4588e2d4b4e
X-GitHub-Login: cRolandoJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Anthropic), model claude-opus-5-5
---
 pkgs/by-name/yq/yq-go/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/yq/yq-go/package.nix b/pkgs/by-name/yq/yq-go/package.nix
index 0b704772c8a9..9c4419863139 100644
--- a/pkgs/by-name/yq/yq-go/package.nix
+++ b/pkgs/by-name/yq/yq-go/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "yq-go";
-  version = "4.53.3";
+  version = "4.54.1";
 
   src = fetchFromGitHub {
     owner = "mikefarah";
     repo = "yq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e4/Tu40Fe2DKzP7+ZLqkWty+VJ5eWGyKAwH0U07gQeg=";
+    hash = "sha256-XuFeCF8oyURkcBuQsv2ePjRST/nZtHh+PnLFwD/GMCM=";
   };
 
-  vendorHash = "sha256-B+FGknoNYfWXT8nx0teSCdT9i18VJMv8L1dv1w8gcF8=";
+  vendorHash = "sha256-CaglyW5YwmukObKYXMTsTiLY31gs2bgLwyTfxJUtTdY=";
 
   nativeBuildInputs = lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     installShellFiles
@@ -43,7 +43,7 @@ buildGoModule (finalAttrs: {
   passthru = {
     tests = {
       simple = runCommand "yq-go-test" { } ''
-        echo "test: 1" | ${finalAttrs.finalPackage}/bin/yq eval -j > $out
+        echo "test: 1" | ${finalAttrs.finalPackage}/bin/yq eval -o=json > $out
         [ "$(cat $out | tr -d $'\n ')" = '{"test":1}' ]
       '';
     };
