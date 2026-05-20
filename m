From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqld: 0.24.32 -> 0.24.33
Date: Wed, 20 May 2026 05:38:22 +0000
Message-ID: <522146.patch.2b6d3b8127d5@nixpkgs.nixlore.dev>
In-Reply-To: <522146@nixpkgs.nixlore.dev>
References: <522146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522146/commits/2b6d3b8127d5b19693bc13fd931115f531d1750a
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqld/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sq/sqld/package.nix b/pkgs/by-name/sq/sqld/package.nix
index c2c9761e418e..815a222044a1 100644
--- a/pkgs/by-name/sq/sqld/package.nix
+++ b/pkgs/by-name/sq/sqld/package.nix
@@ -16,31 +16,23 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sqld";
-  version = "0.24.32";
+  version = "0.24.33";
 
   src = fetchFromGitHub {
     owner = "tursodatabase";
     repo = "libsql";
     tag = "libsql-server-v${finalAttrs.version}";
-    hash = "sha256-CiTJ9jLANBrncz/O/0k2/UI/qGCTGWLZuLQdncunlX8";
+    hash = "sha256-ufpYZdw/96QIQ43ex4FTA/aulouZPDkbmSt7X4YnEzo=";
   };
 
-  patches = [
-    # https://github.com/tursodatabase/libsql/pull/1981
-    # A CMakeLists.txt broke builds by forcing the '-msse4.2' and '-maes' x86-specific compile flags,
-    # when compiling with Clang, regardless of the host platform's architecture.
-    (fetchpatch {
-      url = "https://github.com/tursodatabase/libsql/commit/5ce88e8cf9476ea64453bf1532d75c8faf037aad.patch";
-      hash = "sha256-5M6XNp0EpCZMZb7NC7TBGBVdZLkC74vwqEnVTCZ7n5U=";
-    })
-  ];
+  patches = [ ];
 
   cargoBuildFlags = [
     "--bin"
     "sqld"
   ];
 
-  cargoHash = "sha256-4Ma/17t+EmmjiYICBLhJifQez0dnwtjhlkmoQrAIG+s";
+  cargoHash = "sha256-n2STJfX1sEeSbr3v9xst3S7UgLrUIdqfokqlHLWCVzY=";
 
   nativeBuildInputs = [
     cmake
