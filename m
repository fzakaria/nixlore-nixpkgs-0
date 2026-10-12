From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfp: add riscv64-linux support
Date: Mon, 12 Oct 2026 12:31:22 +0000
Message-ID: <573179.patch.08f873376504@nixpkgs.nixlore.dev>
In-Reply-To: <573179@nixpkgs.nixlore.dev>
References: <573179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573179/commits/08f8733765044b24d31089290311823224c77f51
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zfp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
index ed5f50601099..9ea6cac61595 100644
--- a/pkgs/by-name/zf/zfp/package.nix
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -102,7 +102,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.spease ];
     # 64-bit only
-    platforms = lib.platforms.aarch64 ++ lib.platforms.x86_64;
+    platforms = [ lib.systems.inspect.patterns.is64bit ];
     mainProgram = "zfp";
   };
 })
