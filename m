From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djmount: drop
Date: Tue, 19 May 2026 10:46:16 +0000
Message-ID: <521894.patch.ae0e237b57a0@nixpkgs.nixlore.dev>
In-Reply-To: <521894@nixpkgs.nixlore.dev>
References: <521894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521894/commits/ae0e237b57a04540d48beec6fa3a9d029ac5146d
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djmount/package.nix | 41 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/dj/djmount/package.nix

diff --git a/pkgs/by-name/dj/djmount/package.nix b/pkgs/by-name/dj/djmount/package.nix
deleted file mode 100644
index 08e9c6aa1edf..000000000000
--- a/pkgs/by-name/dj/djmount/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  fuse,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "djmount";
-  version = "0.71";
-  src = fetchurl {
-    url = "mirror://sourceforge/djmount/${finalAttrs.version}/djmount-${finalAttrs.version}.tar.gz";
-    sha256 = "0kqf0cy3h4cfiy5a2sigmisx0lvvsi1n0fbyb9ll5gacmy1b8nxa";
-  };
-
-  postPatch = ''
-    # Taken from https://github.com/pupnp/pupnp/pull/334/files
-    substituteInPlace libupnp/threadutil/inc/ithread.h \
-      --replace \
-        "#define ithread_mutexattr_setkind_np pthread_mutexattr_setkind_np" \
-        '#define ithread_mutexattr_setkind_np pthread_mutexattr_settype'
-  '';
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ fuse ];
-
-  # Workaround build failure on -fno-common toolchains like upstream
-  # gcc-10. Otherwise build fails as:
-  #   ld: libupnp/upnp/.libs/libupnp.a(libupnp_la-gena_ctrlpt.o):libupnp/upnp/src/inc/upnpapi.h:163:
-  #     multiple definition of `pVirtualDirList'; libupnp/upnp/.libs/libupnp.a(libupnp_la-upnpapi.o):libupnp/upnp/src/inc/upnpapi.h:163: first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  meta = {
-    homepage = "https://djmount.sourceforge.net/";
-    description = "UPnP AV client, mounts as a Linux filesystem the media content of compatible UPnP AV devices";
-    mainProgram = "djmount";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl2Plus;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9c834c5feb27..9038e7aa4dc2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -611,6 +611,7 @@ mapAliases {
   dfilemanager = throw "'dfilemanager' has been dropped as it was unmaintained"; # Added 2025-06-03
   discord-screenaudio = throw "discord-screenaudio has been removed because it was archived upstream. Use vesktop instead."; # added 2025-11-29
   DisnixWebService = warnAlias "'DisnixWebService' has been renamed to 'disnix-web-service'" disnix-web-service; # Added 2026-01-14
+  djmount = throw "'djmount' has been removed as it is no longer maintained"; # Added 2026-05-19
   dleyna-connector-dbus = throw "'dleyna-connector-dbus' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dleyna-core = throw "'dleyna-core' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dleyna-renderer = throw "'dleyna-renderer' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
