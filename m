From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libnids: remove
Date: Fri, 27 Nov 2026 17:30:59 +0000
Message-ID: <594270.patch.43d2f5456e2a@nixpkgs.nixlore.dev>
In-Reply-To: <594270@nixpkgs.nixlore.dev>
References: <594270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594270/commits/43d2f5456e2a636966b1d38d7358b486aee7eb10
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnids/package.nix | 49 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/li/libnids/package.nix

diff --git a/pkgs/by-name/li/libnids/package.nix b/pkgs/by-name/li/libnids/package.nix
deleted file mode 100644
index 163bf61a4855..000000000000
--- a/pkgs/by-name/li/libnids/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  libpcap,
-  glib,
-  pkg-config,
-  libnet,
-}:
-stdenv.mkDerivation {
-  pname = "libnids";
-  version = "1.24";
-  src = fetchzip {
-    url = "mirror://sourceforge/libnids/libnids-1.24.tar.gz";
-    sha256 = "1cblklfdfxcmy0an6xyyzx4l877xdawhjd28daqfsvrh81mb07k1";
-  };
-
-  postPatch = ''
-    substituteInPlace src/Makefile.in \
-      --replace-fail ar '${stdenv.cc.targetPrefix}ar'
-  '';
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    libpcap
-    glib
-    libnet
-  ];
-
-  /*
-    Quoting the documentation of glib: g_thread_init has been deprecated since
-    version 2.32 and should not be used in newly-written code.  This function is
-    no longer necessary. The GLib threading system is automatically initialized
-    at the start of your program.
-
-    this is necessary for dsniff to compile; otherwise g_thread_init is a missing
-    symbol when linking (?!?)
-  */
-  env.NIX_CFLAGS_COMPILE = "-Dg_thread_init= -std=gnu17 ";
-
-  meta = {
-    description = "E-component of Network Intrusion Detection System which emulates the IP stack of Linux 2.0.x";
-    homepage = "https://libnids.sourceforge.net/";
-    license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.symphorien ];
-    # probably also bsd and solaris
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4ff2eb3d9e07..6c6a7ac4174e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1510,6 +1510,7 @@ mapAliases {
   libmp3splt = throw "'libmp3splt' has been removed due to lack of maintenance upstream."; # Added 2025-05-17
   libmusicbrainz3 = throw "libmusicbrainz3 has been removed as it was obsolete and unused"; # Added 2025-09-16
   libmusicbrainz5 = libmusicbrainz; # Added 2025-09-16
+  libnids = throw "'libnids' has been removed as it is unmaintained and it only user in nixpkgs was removed"; # Added 2026-11-27
   libomxil-bellagio = throw "'libomxil-bellagio' has been removed, as it has been unmaintained upstream for over 15 years"; # Added 2026-11-07
   libosmo-sccp = throw "'libosmo-sccp' has been renamed to/replaced by 'libosmo-sigtran'"; # Converted to throw 2025-10-27
   libpng12 = "'libpng12' has been removed as it was suceptible to various security issues and long superseded by the libpng 1.6 ABI."; # Added 2026-10-23
