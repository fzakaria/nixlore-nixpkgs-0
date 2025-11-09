From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaup: fix broken darwin build - fix # ld: unknown option: --export-dynamic error
Date: Sun, 09 Nov 2025 15:32:12 +0000
Message-ID: <460081.patch.3868dfa35e83@nixpkgs.nixlore.dev>
In-Reply-To: <460081@nixpkgs.nixlore.dev>
References: <460081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460081/commits/3868dfa35e83f2ee508fcdac3fb939e3cb58f576
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaup/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yaup/package.nix b/pkgs/by-name/ya/yaup/package.nix
index 367af835faa9..d0c287320a26 100644
--- a/pkgs/by-name/ya/yaup/package.nix
+++ b/pkgs/by-name/ya/yaup/package.nix
@@ -30,6 +30,12 @@ stdenv.mkDerivation {
     })
   ];
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Replace GNU ld's --export-dynamic with macOS linker equivalent
+    substituteInPlace src/Makefile.in \
+      --replace-fail '-Wl,--export-dynamic' '-Wl,-export_dynamic'
+  '';
+
   nativeBuildInputs = [
     intltool
     pkg-config
@@ -52,8 +58,6 @@ stdenv.mkDerivation {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ fgaz ];
     platforms = platforms.all;
-    # ld: unknown option: --export-dynamic
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "yaup";
   };
 }
