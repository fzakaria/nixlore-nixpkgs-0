From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luarocks-packages-updater: normalize preserved licenses
Date: Thu, 17 Sep 2026 16:12:38 +0000
Message-ID: <564271.patch.295b53ace810@nixpkgs.nixlore.dev>
In-Reply-To: <564271@nixpkgs.nixlore.dev>
References: <564271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564271/commits/295b53ace81008e0c8968a25a8b878c1912c88d0
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normalize known license metadata when writing preserved package expressions as well as freshly fetched ones. Regenerate lzn-auto-require metadata using the existing GPL-2.0 mapping.
---
 pkgs/by-name/lu/luarocks-packages-updater/updater.py | 2 ++
 pkgs/development/lua-modules/generated-packages.nix  | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
index 1c59ee4e2171..76d2a760ce90 100755
--- a/pkgs/by-name/lu/luarocks-packages-updater/updater.py
+++ b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
@@ -260,6 +260,8 @@ class LuaEditor(nixpkgs_plugin_update.Editor):
             )
             f.write(header2)
             for plugin, nix_expr in results:
+                # Preserved packages also need canonical license metadata.
+                nix_expr = normalize_license_metadata(nix_expr)
                 f.write(f"  {plugin.normalized_name} = {nix_expr}")
             f.write(FOOTER)
             f.flush()
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index bf97d961b2e0..f71a99893861 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -4607,7 +4607,7 @@ final: prev: {
       meta = {
         homepage = "https://github.com/horriblename/lzn-auto-require";
         maintainers = with lib.maintainers; [ mrcjkb ];
-        license.fullName = "GPL-2.0";
+        license = lib.licenses.gpl2Only;
         description = "Auto load optional plugins via lua modules with lz.n";
       };
     }
