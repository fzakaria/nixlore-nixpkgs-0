From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xc: 0.8.6 -> 0.9.0
Date: Fri, 09 Jan 2026 14:51:33 +0000
Message-ID: <478432.patch.73c258c64900@nixpkgs.nixlore.dev>
In-Reply-To: <478432@nixpkgs.nixlore.dev>
References: <478432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478432/commits/73c258c64900613d308bd5bbdf48f7ef1fad0c88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xc/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xc/xc/package.nix b/pkgs/by-name/xc/xc/package.nix
index 9a2e7b287c8f..a27106118a1b 100644
--- a/pkgs/by-name/xc/xc/package.nix
+++ b/pkgs/by-name/xc/xc/package.nix
@@ -8,19 +8,21 @@
 
 buildGoModule (finalAttrs: {
   pname = "xc";
-  version = "0.8.6";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "joerdav";
     repo = "xc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q17ldwHp1Wp/u0BkUZiA1pRJaFpo/5iDW011k9qkIEA=";
+    hash = "sha256-hOwRPTH7vE8/U8UuT1z0yyRZvCGvKSX/Ncs4lFwVGVU=";
   };
 
   vendorHash = "sha256-EbIuktQ2rExa2DawyCamTrKRC1yXXMleRB8/pcKFY5c=";
 
   subPackages = [ "cmd/xc" ];
 
+  env.CGO_ENABLED = 0;
+
   ldflags = [
     "-s"
     "-w"
