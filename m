From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] getxbook: drop
Date: Thu, 24 Sep 2026 10:01:27 +0000
Message-ID: <566461.patch.bc6e5fa21784@nixpkgs.nixlore.dev>
In-Reply-To: <566461@nixpkgs.nixlore.dev>
References: <566461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566461/commits/bc6e5fa21784f69d0be59e408095d5e78a1b66a6
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/getxbook/package.nix | 38 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/ge/getxbook/package.nix

diff --git a/pkgs/by-name/ge/getxbook/package.nix b/pkgs/by-name/ge/getxbook/package.nix
deleted file mode 100644
index f1f67e65bdda..000000000000
--- a/pkgs/by-name/ge/getxbook/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  openssl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "getxbook";
-  version = "1.2";
-
-  src = fetchurl {
-    url = "https://njw.me.uk/getxbook/getxbook-${finalAttrs.version}.tar.xz";
-    sha256 = "0ihwrx4gspj8l7fc8vxch6dpjrw1lvv9z3c19f0wxnmnxhv1cjvs";
-  };
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    [ "-Wno-error=deprecated-declarations" ]
-    ++ lib.optionals (!stdenv.cc.isClang) [
-      "-Wno-error=format-truncation"
-      "-Wno-error=stringop-overflow"
-    ]
-  );
-
-  buildInputs = [ openssl ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  meta = {
-    # last successful hydra build on darwin was in 2023
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Collection of tools to download books from Google Books";
-    homepage = "https://njw.me.uk/getxbook/";
-    license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ obadz ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a3122d2a50de..c639ed97a9a4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -977,6 +977,7 @@ mapAliases {
   geos_3_9 = throw "geos_3_9 has been removed from nixpkgs. Please use a more recent 'geos' instead."; # Added 2025-09-21
   gepetto-viewer = throw "'gepetto-viewer' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
   gepetto-viewer-corba = throw "'gepetto-viewer-corba' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
+  getxbook = throw "'getxbook' has been removed as it was unmaintained upstream"; # Added 2026-09-19
   gexiv2 = throw "'gexiv2' attribute has been removed from nixpkgs. Use a 'gexiv2_*' attribute with an explicit ABI version instead."; # Added 2026-09-04
   gfie = throw "'gfie' has been removed as it depended on EOL qt5 webengine"; # Added 2026-04-17
   gfn-electron = throw "gfn-electron has been removed from Nixpkgs as it's abandoned upstream"; # Added 2025-11-05
