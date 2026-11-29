From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] luabind_luajit: migrate to by-name
Date: Sun, 29 Nov 2026 17:51:33 +0000
Message-ID: <595147.patch.61cb26e97872@nixpkgs.nixlore.dev>
In-Reply-To: <595147@nixpkgs.nixlore.dev>
References: <595147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595147/commits/61cb26e97872a45758515de699d1f98709033136
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luabind_luajit/package.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix            | 2 --
 2 files changed, 8 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/lu/luabind_luajit/package.nix

diff --git a/pkgs/by-name/lu/luabind_luajit/package.nix b/pkgs/by-name/lu/luabind_luajit/package.nix
new file mode 100644
index 000000000000..d45ec1316d4c
--- /dev/null
+++ b/pkgs/by-name/lu/luabind_luajit/package.nix
@@ -0,0 +1,8 @@
+{
+  luabind,
+  luajit,
+}:
+
+luabind.override {
+  lua5_1 = luajit;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69ab3f9d0e0f..5a15c3ce355a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5646,8 +5646,6 @@ with pkgs;
     libxml2
     ;
 
-  luabind_luajit = luabind.override { lua = luajit; };
-
   luksmeta = callPackage ../development/libraries/luksmeta {
     asciidoc = asciidoc-full;
   };
