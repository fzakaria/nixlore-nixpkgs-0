From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] premake5: add riscv64-linux support
Date: Thu, 22 Oct 2026 12:32:51 +0000
Message-ID: <577352.patch.159484d9b454@nixpkgs.nixlore.dev>
In-Reply-To: <577352@nixpkgs.nixlore.dev>
References: <577352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577352/commits/159484d9b45465c86f11078873c3126741d5690e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/premake/5.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/tools/misc/premake/5.nix b/pkgs/development/tools/misc/premake/5.nix
index b1e83f610786..b5c0fc45e3c7 100644
--- a/pkgs/development/tools/misc/premake/5.nix
+++ b/pkgs/development/tools/misc/premake/5.nix
@@ -89,10 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "premake5";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.sarahec ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "aarch64-darwin"
-    ];
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
   };
 })
