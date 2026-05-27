From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unifiedpush-common-proxies: 2.0.1 -> 3.1.0
Date: Wed, 27 May 2026 20:07:48 +0000
Message-ID: <524990.patch.bd2d158c338c@nixpkgs.nixlore.dev>
In-Reply-To: <524990@nixpkgs.nixlore.dev>
References: <524990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524990/commits/bd2d158c338c7589a2aa5b5f500c5c463c3f6ee8
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../un/unifiedpush-common-proxies/package.nix    | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/un/unifiedpush-common-proxies/package.nix b/pkgs/by-name/un/unifiedpush-common-proxies/package.nix
index 770521002496..068ac02a1461 100644
--- a/pkgs/by-name/un/unifiedpush-common-proxies/package.nix
+++ b/pkgs/by-name/un/unifiedpush-common-proxies/package.nix
@@ -1,27 +1,27 @@
 {
   lib,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   buildGoModule,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "unifiedpush-common-proxies";
-  version = "2.0.1";
+  version = "3.1.0";
 
-  src = fetchFromGitHub {
-    owner = "unifiedpush";
+  src = fetchFromCodeberg {
+    owner = "UnifiedPush";
     repo = "common-proxies";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-pMzKK18FZCqJ86nqXfOT7tKCqIw6P0ioxRUi72aef0A=";
+    rev = finalAttrs.version;
+    sha256 = "sha256-VRxwEsQt1LlcMIMEkGqkVtMrqJ7f4tYh3OExE9VITh4=";
   };
 
-  vendorHash = "sha256-wVZR/h0AtwZ1eo7EoRKNzaS2Wp0X01e2u3Ugmsnj644=";
+  vendorHash = "sha256-rGsSuO7cnb9e4A1SnIwfgfz4vu18JzxKtLnDfCSQqck=";
 
   meta = {
     description = "Set of rewrite proxies and gateways for UnifiedPush";
     homepage = "https://github.com/UnifiedPush/common-proxies";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.zimward ];
-    mainProgram = "up_rewrite";
+    mainProgram = "common-proxies";
   };
 })
