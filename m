From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tegaki-zinnia-japanese: drop
Date: Wed, 10 Sep 2025 21:11:42 +0000
Message-ID: <441892.patch.ddf47981d25b@nixpkgs.nixlore.dev>
In-Reply-To: <441892@nixpkgs.nixlore.dev>
References: <441892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441892/commits/ddf47981d25b92ca230c2a7f8aa5b27b33dcd57a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/tegaki-zinnia-japanese/package.nix     | 28 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/te/tegaki-zinnia-japanese/package.nix

diff --git a/pkgs/by-name/te/tegaki-zinnia-japanese/package.nix b/pkgs/by-name/te/tegaki-zinnia-japanese/package.nix
deleted file mode 100644
index 5d31375643a1..000000000000
--- a/pkgs/by-name/te/tegaki-zinnia-japanese/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-}:
-
-stdenv.mkDerivation {
-  pname = "tegaki-zinnia-japanese";
-  version = "0.3";
-
-  src = fetchurl {
-    url = "http://www.tegaki.org/releases/0.3/models/tegaki-zinnia-japanese-0.3.zip";
-    sha256 = "1nmg9acxhcqly9gwkyb9m0hpy76fll91ywk4b1q4xms0ajxip1h7";
-  };
-
-  meta = with lib; {
-    description = "Japanese handwriting model for the Zinnia engine";
-    homepage = "http://tegaki.org/";
-    license = licenses.lgpl21;
-    platforms = platforms.unix;
-    maintainers = [ ];
-  };
-
-  nativeBuildInputs = [ unzip ];
-
-  makeFlags = [ "installpath=$(out)/share/tegaki/models/zinnia/" ];
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 50e9ba5bec9a..abbd34f61a08 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1958,6 +1958,7 @@ mapAliases {
   plv8 = throw "'plv8' has been removed. Use 'postgresqlPackages.plv8' instead."; # Added 2025-07-19
   postcss-cli = throw "postcss-cli has been removed because it was broken"; # added 2025-03-24
   postgis = throw "'postgis' has been removed. Use 'postgresqlPackages.postgis' instead."; # Added 2025-07-19
+  tegaki-zinnia-japanese = throw "'tegaki-zinnia-japanese' has been removed due to lack of maintenance"; # Added 2025-09-10
   tex-match = throw "'tex-match' has been removed due to lack of maintenance upstream. Consider using 'hieroglyphic' instead"; # Added 2024-09-24
   texinfo5 = throw "'texinfo5' has been removed from nixpkgs"; # Added 2024-09-10
   timescaledb = throw "'timescaledb' has been removed. Use 'postgresqlPackages.timescaledb' instead."; # Added 2025-07-19
