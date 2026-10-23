From: "TheRealGramdalf" <gramdalftech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixpkgs.config: fix broken `nixpkgs.overlays` example
Date: Fri, 23 Oct 2026 18:52:13 +0000
Message-ID: <577986.patch.e68ef624dbac@nixpkgs.nixlore.dev>
In-Reply-To: <577986@nixpkgs.nixlore.dev>
References: <577986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577986/commits/e68ef624dbac147931f397afefb0ca0a45f4a4b7
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example for the `nixpkgs.overlays` option has not been updated in seven years, and included attributes that `openssh` no longer accepts.
It has also now been updated to use the newer `final: prev:` terminology.
---
 nixos/modules/misc/nixpkgs.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index dcb05e349197..8fd4492913c4 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -178,10 +178,9 @@ in
       default = [ ];
       example = lib.literalExpression ''
         [
-          (self: super: {
-            openssh = super.openssh.override {
-              hpnSupport = true;
-              kerberos = self.libkrb5;
+          (final: prev: {
+            samba4 = prev.samba4.override {
+              enableMDNS = true;
             };
           })
         ]
