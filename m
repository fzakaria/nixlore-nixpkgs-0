From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dumb: remove
Date: Sun, 14 Sep 2025 09:27:00 +0000
Message-ID: <442867.patch.9daf1fa76cc2@nixpkgs.nixlore.dev>
In-Reply-To: <442867@nixpkgs.nixlore.dev>
References: <442867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442867/commits/9daf1fa76cc2e4bf8201782ba28d750035283816
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lutris/fhsenv.nix |  1 -
 pkgs/by-name/du/dumb/package.nix         | 38 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 3 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/du/dumb/package.nix

diff --git a/pkgs/applications/misc/lutris/fhsenv.nix b/pkgs/applications/misc/lutris/fhsenv.nix
index af0a3989708a..98f5c355d226 100644
--- a/pkgs/applications/misc/lutris/fhsenv.nix
+++ b/pkgs/applications/misc/lutris/fhsenv.nix
@@ -79,7 +79,6 @@ buildFHSEnv {
 
       # Adventure Game Studio
       allegro
-      dumb
 
       # Battle.net
       jansson
diff --git a/pkgs/by-name/du/dumb/package.nix b/pkgs/by-name/du/dumb/package.nix
deleted file mode 100644
index 48d25f2601fd..000000000000
--- a/pkgs/by-name/du/dumb/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  allegro,
-  SDL2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dumb";
-  version = "2.0.3";
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    allegro
-    SDL2
-  ];
-
-  src = fetchFromGitHub {
-    owner = "kode54";
-    repo = "dumb";
-    rev = version;
-    sha256 = "1cnq6rb14d4yllr0yi32p9jmcig8avs3f43bvdjrx4r1mpawspi6";
-  };
-
-  cmakeFlags = [
-    "-DBUILD_EXAMPLES='OFF'"
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/kode54/dumb";
-    description = "Module/tracker based music format parser and player library";
-    license = licenses.free; # Derivative of GPL
-    maintainers = with maintainers; [ Madouura ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7a170f07622e..4da52440e64d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -794,6 +794,7 @@ mapAliases {
   du-dust = dust; # Added 2024-01-19
   duckstation = throw "'duckstation' has been removed due to being unmaintained"; # Added 2025-08-03
   duckstation-bin = throw "'duckstation-bin' has been removed due to being unmaintained"; # Added 2025-08-03
+  dumb = throw "'dumb' has been archived by upstream. Upstream recommends libopenmpt as a replacement."; # Added 2025-09-14
   dump1090 = dump1090-fa; # Added 2024-02-12
   dwfv = throw "'dwfv' has been removed due to lack of upstream maintenance";
   dylibbundler = throw "'dylibbundler' has been renamed to/replaced by 'macdylibbundler'"; # Converted to throw 2024-10-17
