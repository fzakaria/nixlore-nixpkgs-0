From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] db: fix build with structuredAttrs
Date: Fri, 30 Jan 2026 17:12:46 +0000
Message-ID: <485406.patch.2b382aefc8c6@nixpkgs.nixlore.dev>
In-Reply-To: <485406@nixpkgs.nixlore.dev>
References: <485406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485406/commits/2b382aefc8c69950cca84bed2c8d4fc3ccf772d9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/db/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/db/generic.nix b/pkgs/development/libraries/db/generic.nix
index bbfd5820ffc5..50695b6349db 100644
--- a/pkgs/development/libraries/db/generic.nix
+++ b/pkgs/development/libraries/db/generic.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation (
       popd
     '';
 
-    NIX_CFLAGS_COMPILE = [
+    env.NIX_CFLAGS_COMPILE = toString [
       "-Wno-error=incompatible-pointer-types"
     ];
 
