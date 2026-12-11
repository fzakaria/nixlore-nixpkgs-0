From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] okteto: 3.25.0 -> 3.26.0
Date: Fri, 11 Dec 2026 02:10:33 +0000
Message-ID: <600588.patch.d5d62628ee8c@nixpkgs.nixlore.dev>
In-Reply-To: <600588@nixpkgs.nixlore.dev>
References: <600588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600588/commits/d5d62628ee8cfca928e36f5ec88e52c3a80eddc2
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (Muse Ember 1.1)
---
 pkgs/by-name/ok/okteto/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ok/okteto/package.nix b/pkgs/by-name/ok/okteto/package.nix
index 1f1778bdc0ea..084b1b120c80 100644
--- a/pkgs/by-name/ok/okteto/package.nix
+++ b/pkgs/by-name/ok/okteto/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "okteto";
-  version = "3.25.0";
+  version = "3.26.0";
 
   src = fetchFromGitHub {
     owner = "okteto";
     repo = "okteto";
     tag = finalAttrs.version;
-    hash = "sha256-zXjaYUevyzwkQI1Xd4j6dZJigg+D+KuMExrmxS15a5w=";
+    hash = "sha256-UghXNUZO6UPKM/fiLwFVZYWGTuiHDw5dx6dGoedma9k=";
   };
 
-  vendorHash = "sha256-CroivLnXbHU1oqytgpKsuOHG0mbGn0DUSXslUpmndiA=";
+  vendorHash = "sha256-wyio/31qaJew0AYgGMaeI2kPc68oDruRl0TX1HqrSFU=";
 
   __darwinAllowLocalNetworking = true;
 
@@ -64,6 +64,11 @@ buildGoModule (finalAttrs: {
         "Test_translateJobWithVolumes"
         "Test_translateService"
         "TestProtobufTranslator_Translate_Success"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        # Go on darwin reports x509 errors as `OSStatus -26276` instead of the
+        # Linux `certificate signed by unknown authority` string asserted here
+        "TestInternalAPIHTTPClientDoesNotTrustTheCertificateWithoutIt"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
