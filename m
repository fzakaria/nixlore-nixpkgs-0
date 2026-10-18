From: "Pavel Roskin" <plroskin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tiddlywiki: use `mkPackageOption`
Date: Sun, 18 Oct 2026 05:56:54 +0000
Message-ID: <575497.patch.db0032379d75@nixpkgs.nixlore.dev>
In-Reply-To: <575497@nixpkgs.nixlore.dev>
References: <575497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575497/commits/db0032379d75cb52f5170297fba1c66387956324
X-GitHub-Login: proski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/tiddlywiki.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/tiddlywiki.nix b/nixos/modules/services/misc/tiddlywiki.nix
index 2f43bce4d962..1258ccbf5914 100644
--- a/nixos/modules/services/misc/tiddlywiki.nix
+++ b/nixos/modules/services/misc/tiddlywiki.nix
@@ -10,7 +10,7 @@ let
   listenParams = lib.concatStrings (
     lib.mapAttrsToList (n: v: " '${n}=${toString v}' ") cfg.listenOptions
   );
-  exe = lib.getExe pkgs.tiddlywiki;
+  exe = lib.getExe cfg.package;
   name = "tiddlywiki";
   dataDir = "/var/lib/" + name;
 
@@ -21,6 +21,8 @@ in
 
     enable = lib.mkEnableOption "TiddlyWiki nodejs server";
 
+    package = lib.mkPackageOption pkgs "tiddlywiki" { };
+
     listenOptions = lib.mkOption {
       type = lib.types.attrs;
       default = { };
