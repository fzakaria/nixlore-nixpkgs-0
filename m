From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openssh: expose withPAM in passthru
Date: Tue, 06 Oct 2026 18:54:04 +0000
Message-ID: <570978.patch.4a2e4a61d5b7@nixpkgs.nixlore.dev>
In-Reply-To: <570978@nixpkgs.nixlore.dev>
References: <570978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570978/commits/4a2e4a61d5b72e837ad07e0aab0ed79a4b8a4186
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 2d59895f0dec..9525e5669dbb 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -255,7 +255,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    inherit withKerberos;
+    inherit withKerberos withPAM;
     tests =
       let
         withThisSsh =
