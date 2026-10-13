From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prpll: add riscv64-linux support
Date: Tue, 13 Oct 2026 10:07:41 +0000
Message-ID: <573550.patch.5993b3d6d80c@nixpkgs.nixlore.dev>
In-Reply-To: <573550@nixpkgs.nixlore.dev>
References: <573550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573550/commits/5993b3d6d80ce156da69a9f581c7a61ca67d30e0
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prpll/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/prpll/package.nix b/pkgs/by-name/pr/prpll/package.nix
index 75d0bb73a53c..1eca2f6aedfe 100644
--- a/pkgs/by-name/pr/prpll/package.nix
+++ b/pkgs/by-name/pr/prpll/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  # Fix stricter compilation rules on aarch64
+  # Fix stricter compilation rules on aarch64 and riscv64
   postPatch = ''
     substituteInPlace src/common.h \
       --replace-fail "__float128" "_Float128"
@@ -51,10 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/preda/gpuowl";
     maintainers = with lib.maintainers; [ dstremur ];
     license = lib.licenses.gpl3Only;
-    platforms = [
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
+    platforms = lib.platforms.linux;
     mainProgram = "prpll";
   };
 })
