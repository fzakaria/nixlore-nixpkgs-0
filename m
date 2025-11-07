From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] cudaPackages.buildRedist: conditionally depend on removeStubsFromRunpathHook
Date: Fri, 07 Nov 2025 09:39:21 +0000
Message-ID: <459416.patch.413abbfe75a7@nixpkgs.nixlore.dev>
In-Reply-To: <459416@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416/commits/413abbfe75a776b3db48510dab358766486ea800
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/buildRedist/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
index 831920a57e30..e04ca914ad9d 100644
--- a/pkgs/development/cuda-modules/buildRedist/default.nix
+++ b/pkgs/development/cuda-modules/buildRedist/default.nix
@@ -343,14 +343,14 @@ extendMkDerivation {
       inherit allowFHSReferences;
       inherit includeRemoveStubsFromRunpathHook;
 
-      postFixup = postFixup + ''
-        if [[ -n "''${includeRemoveStubsFromRunpathHook:-}" ]] ; then
+      postFixup =
+        postFixup
+        + optionalString finalAttrs.includeRemoveStubsFromRunpathHook ''
           nixLog "installing stub removal runpath hook"
           mkdir -p "''${!outputStubs:?}/nix-support"
           printWords >>"''${!outputStubs:?}/nix-support/propagated-build-inputs" \
             "${getDev removeStubsFromRunpathHook}"
-        fi
-      '';
+        '';
 
       passthru = passthru // {
         inherit redistName release;
