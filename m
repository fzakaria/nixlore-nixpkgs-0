From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.primp: fix with new boringssl
Date: Tue, 30 Sep 2025 09:20:56 +0000
Message-ID: <447429.patch.636fb48f59cf@nixpkgs.nixlore.dev>
In-Reply-To: <447429@nixpkgs.nixlore.dev>
References: <447429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447429/commits/636fb48f59cfe0a5c509257f3e95acf87a33cb2f
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/primp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
index 0140719e10a3..08b4181f9e00 100644
--- a/pkgs/development/python-modules/primp/default.nix
+++ b/pkgs/development/python-modules/primp/default.nix
@@ -39,7 +39,7 @@ let
       (lib.optionalString stdenv.hostPlatform.isDarwin ''
         rm ../BUILD
       '')
-      + oa.preBuild;
+      + (oa.preBuild or "");
 
     env.NIX_CFLAGS_COMPILE =
       oa.env.NIX_CFLAGS_COMPILE
