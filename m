From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] luabind_luajit: rename from luabind_luajit to luabind-luajit
Date: Sun, 29 Nov 2026 17:51:34 +0000
Message-ID: <595147.patch.dc7cb56e9d5c@nixpkgs.nixlore.dev>
In-Reply-To: <595147@nixpkgs.nixlore.dev>
References: <595147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595147/commits/dc7cb56e9d5c4d0aa5725b40ceb6d8a82666729a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luabind-luajit/package.nix | 8 ++++++++
 pkgs/by-name/lu/luabind_luajit/package.nix | 8 --------
 pkgs/top-level/aliases.nix                 | 1 +
 3 files changed, 9 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/lu/luabind-luajit/package.nix
 delete mode 100644 pkgs/by-name/lu/luabind_luajit/package.nix

diff --git a/pkgs/by-name/lu/luabind-luajit/package.nix b/pkgs/by-name/lu/luabind-luajit/package.nix
new file mode 100644
index 000000000000..d45ec1316d4c
--- /dev/null
+++ b/pkgs/by-name/lu/luabind-luajit/package.nix
@@ -0,0 +1,8 @@
+{
+  luabind,
+  luajit,
+}:
+
+luabind.override {
+  lua5_1 = luajit;
+}
diff --git a/pkgs/by-name/lu/luabind_luajit/package.nix b/pkgs/by-name/lu/luabind_luajit/package.nix
deleted file mode 100644
index d45ec1316d4c..000000000000
--- a/pkgs/by-name/lu/luabind_luajit/package.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{
-  luabind,
-  luajit,
-}:
-
-luabind.override {
-  lua5_1 = luajit;
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8e158a8b9842..0b10c41593a0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1747,6 +1747,7 @@ mapAliases {
   LPCNet = throw "'LPCNet' has been renamed to/replaced by 'lpcnet'"; # Converted to throw 2025-10-27
   ltex-ls = throw "'ltex-ls' has been removed because it was archived upstream on 2026-04-12. Consider using 'ltex-ls-plus' instead"; # Added 2026-10-28
   lttv = throw "'lttv' has been removed, as it is broken and unmaintained. Upstream suggests using 'tracecompass' or 'babeltrace2' instead"; # Added 2026-05-04
+  luabind_luajit = warnAlias "'luabind_luajit' has been renamed to 'luabind-luajit'" luabind-luajit; # Added 2026-02-08
   luci-go = throw "luci-go has been removed since it was unused and failing to build for 5 months"; # Added 2025-08-27
   lukesmithx-st = throw "'lukesmithxyz-st' has been removed, as it is unmaintained"; # Added 2026-08-31
   luminanceHDR = throw "'luminanceHDR' has been removed as it depended on EOL qt5 webengine and was unmaintained"; # Added 2026-04-17
