From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adhammer: add dependency on aws-lc
Date: Sat, 07 Nov 2026 23:43:44 +0000
Message-ID: <584743.patch.08cbc7d407e3@nixpkgs.nixlore.dev>
In-Reply-To: <584743@nixpkgs.nixlore.dev>
References: <584743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584743/commits/08cbc7d407e30b9e9fb996d676fe77f39732ccc4
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adhammer/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adhammer/package.nix b/pkgs/by-name/ad/adhammer/package.nix
index 658dc3393c64..a6b388451352 100644
--- a/pkgs/by-name/ad/adhammer/package.nix
+++ b/pkgs/by-name/ad/adhammer/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   nix-update-script,
   openssl,
+  aws-lc,
   pkg-config,
   rustPlatform,
   versionCheckHook,
@@ -28,7 +29,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.bindgenHook
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    aws-lc
+  ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
