From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] writers.writeCosh{,Bin}: add tests
Date: Wed, 18 Nov 2026 18:20:53 +0000
Message-ID: <590020.patch.73085662913f@nixpkgs.nixlore.dev>
In-Reply-To: <590020@nixpkgs.nixlore.dev>
References: <590020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590020/commits/73085662913fe9739ffb40f3152d85707d3b28e1
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/test.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index 91dd57a23763..894be508c660 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -24,6 +24,8 @@ let
     writeBashBin
     writeBabashka
     writeBabashkaBin
+    writeCosh
+    writeCoshBin
     writeDash
     writeDashBin
     writeFish
@@ -102,6 +104,12 @@ recurseIntoAttrs {
       ''
     );
 
+    cosh = expectSuccessBin (
+      writeCoshBin "test-writers-cosh-bin" ''
+        5 range; sum; str; 10 =; if; "success" println; then
+      ''
+    );
+
     fish = expectSuccessBin (
       writeFishBin "test-writers-fish-bin" ''
         if test "test" = "test"
@@ -243,6 +251,12 @@ recurseIntoAttrs {
       ''
     );
 
+    cosh = expectSuccess (
+      writeCosh "test-writers-cosh" ''
+        5 range; sum; str; 10 =; if; "success" println; then;
+      ''
+    );
+
     fish = expectSuccess (
       writeFish "test-writers-fish" ''
         if test "test" = "test"
