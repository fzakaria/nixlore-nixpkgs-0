From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tet: drop
Date: Wed, 10 Sep 2025 21:30:14 +0000
Message-ID: <441896.patch.43cbd2b98bb5@nixpkgs.nixlore.dev>
In-Reply-To: <441896@nixpkgs.nixlore.dev>
References: <441896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441896/commits/43cbd2b98bb5c00ac4a0e917c2a3053fc897e24b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tet/package.nix | 31 -------------------------------
 pkgs/top-level/aliases.nix      |  1 +
 2 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/te/tet/package.nix

diff --git a/pkgs/by-name/te/tet/package.nix b/pkgs/by-name/te/tet/package.nix
deleted file mode 100644
index f7bf33c98e13..000000000000
--- a/pkgs/by-name/te/tet/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-}:
-
-stdenv.mkDerivation ({
-  version = "3.8";
-  pname = "tet";
-
-  src = fetchurl {
-    url = "http://tetworks.opengroup.org/downloads/38/software/Sources/3.8/tet3.8-src.tar.gz";
-    sha256 = "1j57hv56df38w249l595b8rsgmsyvjkbysai03a9724gax5jl9av";
-  };
-
-  patchPhase = "chmod +x configure";
-
-  configurePhase = "./configure -t lite";
-
-  buildPhase = "cd src; make; cd -";
-
-  installPhase = "cd src; make install; cd -; cp -vr $PWD $out";
-
-  meta = {
-    description = "Test Environment Toolkit is used in test applications like The Open Group's UNIX Certification program and the Free Standards Group's LSB Certification program";
-    homepage = "https://tetworks.opengroup.org/Products/tet.htm";
-    license = lib.licenses.artistic1;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 95b404fb3e9a..f79ef88e2f29 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1961,6 +1961,7 @@ mapAliases {
   postcss-cli = throw "postcss-cli has been removed because it was broken"; # added 2025-03-24
   postgis = throw "'postgis' has been removed. Use 'postgresqlPackages.postgis' instead."; # Added 2025-07-19
   tegaki-zinnia-japanese = throw "'tegaki-zinnia-japanese' has been removed due to lack of maintenance"; # Added 2025-09-10
+  tet = throw "'tet' has been removed for lack of maintenance"; # Added 2025-10-12
   tex-match = throw "'tex-match' has been removed due to lack of maintenance upstream. Consider using 'hieroglyphic' instead"; # Added 2024-09-24
   texinfo5 = throw "'texinfo5' has been removed from nixpkgs"; # Added 2024-09-10
   timescaledb = throw "'timescaledb' has been removed. Use 'postgresqlPackages.timescaledb' instead."; # Added 2025-07-19
