From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] haskellPackages: break cycle between iserv-proxy and test packages
Date: Tue, 14 Oct 2025 11:15:55 +0000
Message-ID: <451928.patch.17e6a2954538@nixpkgs.nixlore.dev>
In-Reply-To: <451928@nixpkgs.nixlore.dev>
References: <451928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451928/commits/17e6a2954538f4000fabdef06dc26e282bfbb3b0
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-cross.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-cross.nix b/pkgs/development/haskell-modules/configuration-cross.nix
index cc6242e0cc85..8226fcc03d7b 100644
--- a/pkgs/development/haskell-modules/configuration-cross.nix
+++ b/pkgs/development/haskell-modules/configuration-cross.nix
@@ -12,11 +12,12 @@ self: super: {
   inherit
     (
       let
-        noExternalInterpreter = overrideCabal {
+        breakCycle = overrideCabal {
+          doCheck = false; # test packages themselves like to rely on TH for discovering test cases
           enableExternalInterpreter = false;
         };
       in
-      lib.mapAttrs (_: noExternalInterpreter) { inherit (super) iserv-proxy libiserv network; }
+      lib.mapAttrs (_: breakCycle) { inherit (super) iserv-proxy libiserv network; }
     )
     iserv-proxy
     libiserv
