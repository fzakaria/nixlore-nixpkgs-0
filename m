From: "Kayque Pereira" <114672278+kaypes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] mysql-workbench: fix locale and Python startup errors
Date: Thu, 10 Dec 2026 17:36:15 +0000
Message-ID: <600436.patch.3412d69d4145@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/3412d69d414532f2aee59644eec488c804fa0e8a
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mysql-workbench/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/my/mysql-workbench/package.nix b/pkgs/by-name/my/mysql-workbench/package.nix
index 82de31a97c50..26d56d5e4976 100644
--- a/pkgs/by-name/my/mysql-workbench/package.nix
+++ b/pkgs/by-name/my/mysql-workbench/package.nix
@@ -96,6 +96,15 @@ stdenv.mkDerivation (finalAttrs: {
 
     patchShebangs tools/get_wb_version.sh
 
+    # Python 3.13 removed pipes. Its quote function was an alias for shlex.quote.
+    substituteInPlace plugins/wb.admin/backend/wb_server_management.py \
+      --replace-fail 'import pipes' 'import shlex' \
+      --replace-fail 'pipes.quote' 'shlex.quote'
+
+    # Numeric formatting needs a decimal point, which the built-in C locale provides.
+    substituteInPlace library/base/base/string_utilities.h \
+      --replace-fail 'engLocale = "en_US.UTF-8";' 'engLocale = "C";'
+
     # Fix error: array subscript 1 is outside array bounds of 'bec::NodeId [1]' [-Werror=array-bounds=]
     # At /frontend/linux/workbench/overview_panel.cpp:1318:35
     substituteInPlace frontend/linux/workbench/overview_panel.cpp \
