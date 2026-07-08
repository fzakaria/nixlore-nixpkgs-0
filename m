From: "Ameya Shenoy" <shenoy.ameya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kata-runtime: 3.29.0 -> 3.32.0
Date: Wed, 08 Jul 2026 10:51:58 +0000
Message-ID: <539557.patch.91b37794f439@nixpkgs.nixlore.dev>
In-Reply-To: <539557@nixpkgs.nixlore.dev>
References: <539557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539557/commits/91b37794f43980dc927c3e7310a5840ccf7abde4
X-GitHub-Login: codingcoffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ameya Shenoy <shenoy.ameya@gmail.com>
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/ka/kata-runtime/kata-images.nix | 4 ++--
 pkgs/by-name/ka/kata-runtime/package.nix     | 8 +++-----
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ka/kata-runtime/kata-images.nix b/pkgs/by-name/ka/kata-runtime/kata-images.nix
index 8ed01e19354b..ed6da675716a 100644
--- a/pkgs/by-name/ka/kata-runtime/kata-images.nix
+++ b/pkgs/by-name/ka/kata-runtime/kata-images.nix
@@ -17,8 +17,8 @@ let
 
   imageHash =
     {
-      "x86_64-linux" = "sha256-sHPFf5DKsLjCiCG6PSjCEFcEtzESOxsVD162Ui/nCRc=";
-      "aarch64-linux" = "sha256-43P2MIMfE6+kB4/Ehe0NHmZhcd0/5Tnzj9vml5NxNWk=";
+      "x86_64-linux" = "sha256-ea4/6xjuoiqFebGF+NegGa4B+3Imf/4uULfQbJxqKtc=";
+      "aarch64-linux" = "sha256-cPx6uHXyMZ0x56dLUKx91FjhgkJaYW0nUtLrnfHz0as=";
     }
     ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
index d80fa2e383a3..dd35df110302 100644
--- a/pkgs/by-name/ka/kata-runtime/package.nix
+++ b/pkgs/by-name/ka/kata-runtime/package.nix
@@ -11,7 +11,7 @@
 }:
 
 let
-  version = "3.29.0";
+  version = "3.32.0";
 
   kata-images = callPackage ./kata-images.nix { inherit version; };
 
@@ -34,14 +34,12 @@ buildGoModule rec {
     owner = "kata-containers";
     repo = "kata-containers";
     rev = version;
-    hash = "sha256-AjGqKJVrcfHLY0NosBWFOgKC3eiU9hsFXQsU+LM8XME=";
+    hash = "sha256-dnbzjYDKeAp0wFQcO5VK71vkf7ubVK5Lh9R9jjuro28=";
   };
 
   sourceRoot = "${src.name}/src/runtime";
 
-  vendorHash = null;
-
-  dontConfigure = true;
+  vendorHash = "sha256-HAWobIcqwHL7jgawpOk1ZNx6vG8NApF5Nn60eZ9Fc1c=";
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
