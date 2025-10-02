From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sipwitch: drop
Date: Thu, 02 Oct 2025 00:41:26 +0000
Message-ID: <447862.patch.33454e20327b@nixpkgs.nixlore.dev>
In-Reply-To: <447862@nixpkgs.nixlore.dev>
References: <447862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447862/commits/33454e20327ba1ca26f6bff96a33a470cc66c157
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build, has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 pkgs/by-name/si/sipwitch/package.nix | 45 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/si/sipwitch/package.nix

diff --git a/pkgs/by-name/si/sipwitch/package.nix b/pkgs/by-name/si/sipwitch/package.nix
deleted file mode 100644
index b79edcd0848a..000000000000
--- a/pkgs/by-name/si/sipwitch/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  pkg-config,
-  ucommon,
-  libosip,
-  libexosip,
-  gnutls,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "sipwitch";
-  version = "1.9.15";
-
-  src = fetchurl {
-    url = "mirror://gnu/sipwitch/sipwitch-${version}.tar.gz";
-    sha256 = "2a7aa86a653f6810b3cd9cce6c37b3f70e937e7d14b09fd5c2a70d70588a9482";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    ucommon
-    libosip
-    libexosip
-    gnutls
-    zlib
-  ];
-
-  preConfigure = ''
-    export configureFlags="--sysconfdir=$out/etc"
-  '';
-
-  doCheck = true;
-
-  meta = {
-    description = "Secure peer-to-peer VoIP server that uses the SIP protocol";
-    homepage = "https://www.gnu.org/software/sipwitch/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-    platforms = with lib.platforms; linux;
-    broken = true; # Require libexosip2 < 5.0.0 which is vulnerable to CVE-2014-10375.
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1911c58b7e7c..3eb8d71f1dba 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2337,6 +2337,7 @@ mapAliases {
   silc_client = throw "'silc_client' has been removed because it is unmaintained"; # Added 2025-05-12
   siproxd = throw "'siproxd' has been removed as it was unmaintained and incompatible with newer libosip versions"; # Added 2025-05-18
   sisco.lv2 = throw "'sisco.lv2' has been removed as it was unmaintained and broken"; # Added 2025-08-26
+  sipwitch = throw "'sipwitch' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   sheesy-cli = throw "'sheesy-cli' has been removed due to lack of upstream maintenance"; # Added 2025-01-26
   shout = nodePackages.shout; # Added unknown; moved 2024-10-19
   sky = throw "'sky' has been removed because its upstream website disappeared"; # Added 2024-07-21
