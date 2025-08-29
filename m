From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmutils: drop
Date: Fri, 29 Aug 2025 03:12:10 +0000
Message-ID: <438106.patch.b69c8d2999ed@nixpkgs.nixlore.dev>
In-Reply-To: <438106@nixpkgs.nixlore.dev>
References: <438106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438106/commits/b69c8d2999ed6dff1e497911046acdba1ec77104
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream code hasn’t been updated in the past five years. It is also poorly maintained in nixpkgs, where it even has an incorrect pname. A GitHub search shows no active users.
---
 pkgs/by-name/mm/mmutils/package.nix | 29 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/mm/mmutils/package.nix

diff --git a/pkgs/by-name/mm/mmutils/package.nix b/pkgs/by-name/mm/mmutils/package.nix
deleted file mode 100644
index 7b410dc72e17..000000000000
--- a/pkgs/by-name/mm/mmutils/package.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libxcb,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "wmutils";
-  version = "1.4.1";
-
-  src = fetchFromGitHub {
-    owner = "pockata";
-    repo = "mmutils";
-    rev = "v${version}";
-    sha256 = "08wlb278m5lr218c87yqashk7farzny51ybl5h6j60i7pbpm01ml";
-  };
-
-  buildInputs = [ libxcb ];
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  meta = with lib; {
-    description = "Set of utilities for querying xrandr monitor information";
-    homepage = "https://github.com/pockata/mmutils";
-    license = licenses.isc;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 58e7cf890438..e3d84880d1dd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1564,6 +1564,7 @@ mapAliases {
   minizip2 = pkgs.minizip-ng; # Added 2022-12-28
   miru = throw "'miru' has been removed due to lack maintenance"; # Added 2025-08-21
   mmsd = throw "'mmsd' has been removed due to being unmaintained upstream. Consider using 'mmsd-tng' instead"; # Added 2025-06-07
+  mmutils = throw "'mmutils' has been removed due to being unmaintained upstream"; # Added 2025-08-29
   mod_dnssd = throw "'mod_dnssd' has been renamed to/replaced by 'apacheHttpdPackages.mod_dnssd'"; # Converted to throw 2024-10-17
   mod_fastcgi = throw "'mod_fastcgi' has been renamed to/replaced by 'apacheHttpdPackages.mod_fastcgi'"; # Converted to throw 2024-10-17
   mod_python = throw "'mod_python' has been renamed to/replaced by 'apacheHttpdPackages.mod_python'"; # Converted to throw 2024-10-17
