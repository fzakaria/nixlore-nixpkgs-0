From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbconvert{,-gui}: 1.1.0 -> 1.2.0
Date: Thu, 10 Sep 2026 23:43:20 +0000
Message-ID: <562028.patch.def1cd328319@nixpkgs.nixlore.dev>
In-Reply-To: <562028@nixpkgs.nixlore.dev>
References: <562028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562028/commits/def1cd328319bcc3080dc93245adfb074cc7ea51
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbconvert/gui.nix     | 5 ++++-
 pkgs/by-name/cb/cbconvert/package.nix | 8 +++++---
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cb/cbconvert/gui.nix b/pkgs/by-name/cb/cbconvert/gui.nix
index eb14c439e305..47f6285be55c 100644
--- a/pkgs/by-name/cb/cbconvert/gui.nix
+++ b/pkgs/by-name/cb/cbconvert/gui.nix
@@ -23,7 +23,10 @@ buildGoModule (finalAttrs: {
   ];
   buildInputs = cbconvert.buildInputs ++ [ gtk3 ];
 
-  vendorHash = "sha256-oMW5zfAw2VQSVaB+Z1pE51OtNIFr+PnRMM+oBYNLWxk=";
+  env.GOWORK = "off";
+
+  proxyVendor = true;
+  vendorHash = "sha256-jG8pQdY01MMCumNLBiHdgZ1pvp653WWaUCXD/gEuSpk=";
   modRoot = "cmd/cbconvert-gui";
 
   ldflags = [
diff --git a/pkgs/by-name/cb/cbconvert/package.nix b/pkgs/by-name/cb/cbconvert/package.nix
index 6cdc7255a448..f19a6a1859b9 100644
--- a/pkgs/by-name/cb/cbconvert/package.nix
+++ b/pkgs/by-name/cb/cbconvert/package.nix
@@ -13,16 +13,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "cbconvert";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "gen2brain";
     repo = "cbconvert";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-C2Eox6fpKS0fPB7KFgBn62HKbWYacSVMJK0CkT6+FBU=";
+    hash = "sha256-fLAVX3AlHUp2jmb8AiFeqB4IhVcWxYk0tkjvwWiKwPc=";
   };
 
-  vendorHash = "sha256-uV8aIUKy9HQdZvR3k8CTTrHsh9TyBw21gFTdjR1XJlg=";
+  env.GOWORK = "off";
+
+  vendorHash = "sha256-lR1ZbEDNjJ9+bl8ijdI5/ifC5uIB1rdbnXQh5D2T7NM=";
   modRoot = "cmd/cbconvert";
 
   # The extlib tag forces the github.com/gen2brain/go-unarr module to use external libraries instead of bundled ones.
