From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fresh-editor: 0.4.10 -> 0.5.2
Date: Thu, 01 Oct 2026 05:19:58 +0000
Message-ID: <568892.patch.375532eb62ac@nixpkgs.nixlore.dev>
In-Reply-To: <568892@nixpkgs.nixlore.dev>
References: <568892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568892/commits/375532eb62ac10c8ae74cccfde85cc1caa426c0e
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fresh-editor/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
index d0debe909bd9..354cb14cbc1f 100644
--- a/pkgs/by-name/fr/fresh-editor/package.nix
+++ b/pkgs/by-name/fr/fresh-editor/package.nix
@@ -13,16 +13,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fresh";
-  version = "0.4.10";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "sinelaw";
     repo = "fresh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TrWsqoFvARUBoSLLm0mHdidIOCzNldBun8U7BsMUHVI=";
+    hash = "sha256-g+G/g7Q5jFl7CPsodHQPBimg99BHXiezW01hYLfwI8c=";
   };
 
-  cargoHash = "sha256-xmsgsSoJ8INa0BE6LpebBSBTXMmjGmqkCPmEZSxYDP0=";
+  cargoHash = "sha256-Q4Vf8i8jOr6H1rYXiQHc7TAckzk49512THkjDgKiPes=";
 
   __structuredAttrs = true;
 
@@ -50,7 +50,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \
       --add-flags "--no-upgrade-check" \
       --prefix PATH : ${lib.makeBinPath [ python3 ]}
-    rm -rf $out/bin/fresh.dSYM
   '';
 
   # Tests create a local http server to check update functionality
@@ -67,6 +66,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--lib"
     "--bins"
   ];
+  # cfg(debug_assertions) is not set for release builds, so we need to run tests in debug mode to get the assertions enabled.
+  checkType = "debug";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
