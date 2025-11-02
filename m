From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] xviewer: Switch to girepository-2.0
Date: Sun, 02 Nov 2025 20:05:47 +0000
Message-ID: <457894.patch.c53e5fdeb5b3@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/c53e5fdeb5b3df01351fc0e9e4c717e6a5582040
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://gitlab.gnome.org/GNOME/libpeas/-/issues/58.
---
 pkgs/by-name/xv/xviewer/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/xv/xviewer/package.nix b/pkgs/by-name/xv/xviewer/package.nix
index 40f5c9275929..d4326ad4b1b0 100644
--- a/pkgs/by-name/xv/xviewer/package.nix
+++ b/pkgs/by-name/xv/xviewer/package.nix
@@ -65,6 +65,18 @@ stdenv.mkDerivation rec {
     xapp
   ];
 
+  postPatch = ''
+    # Switch to girepository-2.0
+    substituteInPlace src/main.c \
+      --replace-fail "#include <girepository.h>" "#include <girepository/girepository.h>" \
+      --replace-fail "g_irepository_get_option_group" "gi_repository_get_option_group"
+
+    substituteInPlace src/xviewer-plugin-engine.c \
+      --replace-fail "#include <girepository.h>" "#include <girepository/girepository.h>" \
+      --replace-fail "g_irepository_get_default" "gi_repository_dup_default" \
+      --replace-fail "g_irepository_require" "gi_repository_require"
+  '';
+
   meta = with lib; {
     description = "Generic image viewer from Linux Mint";
     mainProgram = "xviewer";
