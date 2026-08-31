From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hub: fix version; enable structuredAttrs, darwinLocalNetworking
Date: Mon, 31 Aug 2026 21:59:47 +0000
Message-ID: <558591.patch.0f727d2f4b3b@nixpkgs.nixlore.dev>
In-Reply-To: <558591@nixpkgs.nixlore.dev>
References: <558591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558591/commits/0f727d2f4b3b6034789054e78f0c2800bf946134
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hub/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hu/hub/package.nix b/pkgs/by-name/hu/hub/package.nix
index c4d347e3e9a3..7bcb40c95393 100644
--- a/pkgs/by-name/hu/hub/package.nix
+++ b/pkgs/by-name/hu/hub/package.nix
@@ -13,7 +13,9 @@
 
 buildGoModule (finalAttrs: {
   pname = "hub";
-  version = "unstable-2022-12-01";
+  version = "2.14.2-unstable-2022-12-01";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mislav";
@@ -67,6 +69,8 @@ buildGoModule (finalAttrs: {
       --suffix PATH : ${lib.makeBinPath [ git ]}
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     git
   ];
