From: "C4 Patino" <c4patino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miasma: use system aws-lc
Date: Tue, 10 Nov 2026 01:21:45 +0000
Message-ID: <585833.patch.dc7c110d0542@nixpkgs.nixlore.dev>
In-Reply-To: <585833@nixpkgs.nixlore.dev>
References: <585833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585833/commits/dc7c110d05424e6e2fcef2de31c2ed5d77596a48
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miasma/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/miasma/package.nix b/pkgs/by-name/mi/miasma/package.nix
index 257562658b7c..e5fe0e7099c2 100644
--- a/pkgs/by-name/mi/miasma/package.nix
+++ b/pkgs/by-name/mi/miasma/package.nix
@@ -8,6 +8,7 @@
   cacert,
   pkg-config,
   sqlite,
+  aws-lc,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -27,7 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ sqlite ];
+  buildInputs = [
+    aws-lc
+    sqlite
+  ];
 
   nativeCheckInputs = [ cacert ];
 
