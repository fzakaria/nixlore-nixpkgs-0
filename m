From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/top-level/variants.nix: remove unused `makeLLVMParsedPlatform` binding
Date: Sun, 03 May 2026 03:20:43 +0000
Message-ID: <516026.patch.5366731ec9dd@nixpkgs.nixlore.dev>
In-Reply-To: <516026@nixpkgs.nixlore.dev>
References: <516026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516026/commits/5366731ec9dd001ad4ffd883195d280133be799c
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/variants.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
index 2ade962e5d85..28b7ae323956 100644
--- a/pkgs/top-level/variants.nix
+++ b/pkgs/top-level/variants.nix
@@ -11,16 +11,6 @@
   nixpkgsFun,
   overlays,
 }:
-let
-  makeLLVMParsedPlatform =
-    parsed:
-    (
-      parsed
-      // {
-        abi = lib.systems.parse.abis.llvm;
-      }
-    );
-in
 self: super: {
   pkgsLLVM = nixpkgsFun {
     overlays = [
