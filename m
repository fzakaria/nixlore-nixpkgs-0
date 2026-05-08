From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typodermic-{free-fonts,public-domain}: drop
Date: Fri, 08 May 2026 01:54:29 +0000
Message-ID: <517889.patch.bd1234e4757c@nixpkgs.nixlore.dev>
In-Reply-To: <517889@nixpkgs.nixlore.dev>
References: <517889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517889/commits/bd1234e4757c879e80f2b6c5dbb736e898b84213
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ty/typodermic-free-fonts/package.nix      | 38 -------------------
 .../ty/typodermic-public-domain/package.nix   | 36 ------------------
 pkgs/top-level/aliases.nix                    |  2 +
 3 files changed, 2 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/by-name/ty/typodermic-free-fonts/package.nix
 delete mode 100644 pkgs/by-name/ty/typodermic-public-domain/package.nix

diff --git a/pkgs/by-name/ty/typodermic-free-fonts/package.nix b/pkgs/by-name/ty/typodermic-free-fonts/package.nix
deleted file mode 100644
index 07b43ae4386e..000000000000
--- a/pkgs/by-name/ty/typodermic-free-fonts/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchzip,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "typodermic-free-fonts";
-  version = "2024-12";
-
-  src = fetchzip {
-    url = "https://typodermicfonts.com/wp-content/uploads/2024/12/typodermic-free-fonts-2024d.zip";
-    hash = "sha256-tfv0PTu1gOWXxaoiQJNqnhJKGChGlGJqsqsb/xvBfGU=";
-    curlOptsList = [
-      "--user-agent"
-      "Mozilla/5.0"
-    ]; # unbreak their wordpress
-    stripRoot = false;
-  };
-
-  dontUnpack = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/fonts/opentype/
-    cp "$src/"*.otf $out/share/fonts/opentype/
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://typodermicfonts.com/";
-    description = "Typodermic fonts";
-    license = lib.licenses.unfree // {
-      fullName = "Font Software for Desktop End User License Agreement";
-      url = "https://typodermicfonts.com/end-user-license-agreement/";
-    }; # Font is fine for use in printing and display but cannot be embbeded.
-  };
-}
diff --git a/pkgs/by-name/ty/typodermic-public-domain/package.nix b/pkgs/by-name/ty/typodermic-public-domain/package.nix
deleted file mode 100644
index 7cb52113b50e..000000000000
--- a/pkgs/by-name/ty/typodermic-public-domain/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchzip,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "typodermic-public-domain";
-  version = "2024-04";
-
-  src = fetchzip {
-    url = "https://typodermicfonts.com/wp-content/uploads/2024/04/typodermic-public-domain-2024-04.zip";
-    hash = "sha256-grAAU/yL/Q1EyZtrvcgrB6bcXMZoNs7suVYaKibqBOE=";
-    curlOptsList = [
-      "--user-agent"
-      "Mozilla/5.0"
-    ]; # unbreak their wordpress
-    stripRoot = false;
-  };
-
-  dontUnpack = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/fonts
-    cp -a "$src/OpenType Fonts" "$out/share/fonts/opentype"
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://typodermicfonts.com/";
-    description = "Vintage Typodermic fonts";
-    license = lib.licenses.cc0;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 92cd669ee0c1..4513e3637823 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2082,6 +2082,8 @@ mapAliases {
   trust-dns = throw "'trust-dns' has been renamed to/replaced by 'hickory-dns'"; # Converted to throw 2025-10-27
   tvbrowser-bin = throw "'tvbrowser-bin' has been renamed to/replaced by 'tvbrowser'"; # Converted to throw 2025-10-27
   twitterBootstrap = warnAlias "'twitterBootstrap' has been renamed to 'twitter-bootstrap'"; # Added 2026-02-12
+  typodermic-free-fonts = throw "'typodermic-free-fonts' has been removed as it is unmaintained in nixpkgs, and the src is prone to breakage."; # Added 2026-05-07
+  typodermic-public-domain = throw "'typodermic-public-domain' has been removed as it is unmaintained in nixpkgs, and the src is prone to breakage."; # Added 2026-05-07
   typst-fmt = throw "'typst-fmt' has been renamed to/replaced by 'typstfmt'"; # Converted to throw 2025-10-27
   typstfmt = throw "'typstfmt' has been removed due to lack of upstream maintenance, consider using 'typstyle' instead"; # Added 2025-10-26
   uade123 = throw "'uade123' has been renamed to/replaced by 'uade'"; # Converted to throw 2025-10-27
