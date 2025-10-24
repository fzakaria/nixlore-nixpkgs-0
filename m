From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shared_desktop_ontologies: drop
Date: Fri, 24 Oct 2025 22:09:59 +0000
Message-ID: <455380.patch.051f9a689c05@nixpkgs.nixlore.dev>
In-Reply-To: <455380@nixpkgs.nixlore.dev>
References: <455380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455380/commits/051f9a689c05ac1443ecffa540577a2d5e3e4a7a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sh/shared_desktop_ontologies/package.nix  | 36 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shared_desktop_ontologies/package.nix

diff --git a/pkgs/by-name/sh/shared_desktop_ontologies/package.nix b/pkgs/by-name/sh/shared_desktop_ontologies/package.nix
deleted file mode 100644
index c3b84b610709..000000000000
--- a/pkgs/by-name/sh/shared_desktop_ontologies/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "shared-desktop-ontologies";
-  version = "0.11.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/oscaf/shared-desktop-ontologies-${version}.tar.bz2";
-    sha256 = "1m5vnijg7rnwg41vig2ckg632dlczzdab1gsq51g4x7m9k1fdbw2";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  meta = with lib; {
-    homepage = "https://oscaf.sourceforge.net/";
-    description = "Ontologies necessary for the Nepomuk semantic desktop";
-    longDescription = ''
-      The shared-desktop-ontologies package brings the semantic web to the
-      desktop in terms of vocabulary. It contains the well known core
-      ontologies such as RDF and RDFS as well as the Nepomuk ontologies which
-      are used by projects like KDE or Strigi.
-    '';
-    platforms = platforms.all;
-    maintainers = [ maintainers.sander ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7b648852e189..02648f0c6ef4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1373,6 +1373,7 @@ mapAliases {
   setserial = throw "'setserial' has been removed as it had been abandoned upstream"; # Added 2025-05-18
   sexp = throw "'sexp' has been renamed to/replaced by 'sexpp'"; # Converted to throw 2025-10-27
   shadered = throw "shadered has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
+  shared_desktop_ontologies = throw "'shared_desktop_ontologies' has been removed as it had been abandoned upstream"; # Added 2025-11-09
   shipyard = throw "'shipyard' has been renamed to/replaced by 'jumppad'"; # Converted to throw 2025-10-27
   siduck76-st = throw "'siduck76-st' has been renamed to/replaced by 'st-snazzy'"; # Converted to throw 2025-10-27
   sierra-breeze-enhanced = throw "'sierra-breeze-enhanced' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
