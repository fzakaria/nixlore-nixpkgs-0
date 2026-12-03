From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coconutbattery: 4.2.0,192 -> 4.4.1,275
Date: Thu, 03 Dec 2026 13:33:48 +0000
Message-ID: <597061.patch.dfc6ba6bbe9b@nixpkgs.nixlore.dev>
In-Reply-To: <597061@nixpkgs.nixlore.dev>
References: <597061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597061/commits/dfc6ba6bbe9b3ebf27bf6d1b462aefd977d1345a
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coconutbattery/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coconutbattery/package.nix b/pkgs/by-name/co/coconutbattery/package.nix
index 40733c9f1667..ffbdc7da9675 100644
--- a/pkgs/by-name/co/coconutbattery/package.nix
+++ b/pkgs/by-name/co/coconutbattery/package.nix
@@ -6,20 +6,21 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "coconutbattery";
-  version = "4.2.0,192";
+  version = "4.4.1,275";
 
   src = fetchzip {
     url = "https://coconut-flavour.com/downloads/coconutBattery_${
       lib.replaceStrings [ "." "," ] [ "" "_" ] finalAttrs.version
     }.zip";
-    hash = "sha256-pzfg+RAlCbEaBHiU/ZQcBf0Tg0BCfs0UHh62dFQVbz0=";
+    stripRoot = false;
+    hash = "sha256-khHlN5I+8efOUlBWKh2dhehxKS9cZzR7+zNy8B8UKIc=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/Applications/coconutBattery.app
-    cp -R . $out/Applications/coconutBattery.app
+    mkdir -p $out/Applications
+    cp -R coconutBattery.app $out/Applications
 
     runHook postInstall
   '';
