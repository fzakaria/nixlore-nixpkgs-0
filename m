From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cert-x-gen: enable darwin support
Date: Wed, 25 Nov 2026 22:10:53 +0000
Message-ID: <593316.patch.ecab0144fa80@nixpkgs.nixlore.dev>
In-Reply-To: <593316@nixpkgs.nixlore.dev>
References: <593316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593316/commits/ecab0144fa80d2c2dfb46480121ed439d0c93a11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cert-x-gen/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/cert-x-gen/package.nix b/pkgs/by-name/ce/cert-x-gen/package.nix
index 107e3145a721..a5c9e6638526 100644
--- a/pkgs/by-name/ce/cert-x-gen/package.nix
+++ b/pkgs/by-name/ce/cert-x-gen/package.nix
@@ -21,6 +21,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cert-x-gen";
   version = "1.9.2";
 
+  __darwinAllowLocalNetworking = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Bugb-Technologies";
     repo = "cert-x-gen";
@@ -28,10 +31,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-a08Im1jCtFExi0MsiwKmQhi4LolWFMx5hAqpG3kMaHI=";
   };
 
-  __structuredAttrs = true;
-
   postPatch = ''
-    substituteInPlace src/engine/shell/mod.rs --replace-fail /bin/bash ${lib.getExe bash}
+    substituteInPlace src/engine/shell/mod.rs \
+      --replace-fail /bin/bash ${lib.getExe bash}
     patchShebangs tests/fixtures
   '';
 
