From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlock: drop
Date: Sat, 30 Aug 2025 02:59:20 +0000
Message-ID: <438499.patch.c9595aee0ade@nixpkgs.nixlore.dev>
In-Reply-To: <438499@nixpkgs.nixlore.dev>
References: <438499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438499/commits/c9595aee0ade28117d010ed14289a7bc8feba1af
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no valid upstream source.
---
 pkgs/by-name/vl/vlock/eintr.patch | 34 ---------------------------
 pkgs/by-name/vl/vlock/package.nix | 39 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 3 files changed, 1 insertion(+), 73 deletions(-)
 delete mode 100644 pkgs/by-name/vl/vlock/eintr.patch
 delete mode 100644 pkgs/by-name/vl/vlock/package.nix

diff --git a/pkgs/by-name/vl/vlock/eintr.patch b/pkgs/by-name/vl/vlock/eintr.patch
deleted file mode 100644
index 64f432434324..000000000000
--- a/pkgs/by-name/vl/vlock/eintr.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-In systemd I have seen this error, using it as a service:
-
-vlock-start[14567]: vlock-new: could not activate new terminal: Interrupted system call
-
-I think this should fix that.
-
-Also on github: https://github.com/viric/vlock/commit/781a26087f83c7247601b6f82f784cca9266694e
-
-diff --git a/modules/new.c b/modules/new.c
-index e9b15fb..7aed640 100644
---- a/modules/new.c
-+++ b/modules/new.c
-@@ -103,9 +103,19 @@ static char *get_console_name(int n)
-  * file descriptor. */
- static int activate_console(int consfd, int vtno)
- {
--  int c = ioctl(consfd, VT_ACTIVATE, vtno);
-+  int c;
-+  do {
-+    c = ioctl(consfd, VT_ACTIVATE, vtno);
-+  } while(c != 0 && errno == EINTR);
- 
--  return c < 0 ? c : ioctl(consfd, VT_WAITACTIVE, vtno);
-+  if (c < 0)
-+      return c;
-+
-+  do {
-+    c = ioctl(consfd, VT_WAITACTIVE, vtno);
-+  } while(c != 0 && errno == EINTR);
-+
-+  return c;
- }
- 
- struct new_console_context {
diff --git a/pkgs/by-name/vl/vlock/package.nix b/pkgs/by-name/vl/vlock/package.nix
deleted file mode 100644
index a0d13df609a3..000000000000
--- a/pkgs/by-name/vl/vlock/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pam,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "vlock";
-  version = "2.2.2";
-
-  src = fetchurl {
-    url = "mirror://debian/pool/main/v/vlock/vlock_${version}.orig.tar.gz";
-    sha256 = "1b9gv7hmlb8swda5bn40lp1yki8b8wv29vdnhcjqfl6ir98551za";
-  };
-
-  prePatch = ''
-    sed -i -e '/INSTALL/ {
-      s/-[og] [^ ]*//g; s/4711/755/
-    }' Makefile modules/Makefile
-  '';
-
-  patches = [ ./eintr.patch ];
-
-  configureFlags = [
-    "VLOCK_GROUP=root"
-    "ROOT_GROUP=root"
-  ];
-
-  buildInputs = [ pam ];
-
-  meta = with lib; {
-    description = "Virtual console locking program";
-    license = licenses.gpl2Only;
-    maintainers = [ ];
-    platforms = platforms.linux;
-    mainProgram = "vlock";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 58e7cf890438..5af8b4766357 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2402,6 +2402,7 @@ mapAliases {
   vistafonts-cht = vista-fonts-cht; # Added 2025-02-03
   vkBasalt = vkbasalt; # Added 2022-11-22
   vkdt-wayland = vkdt; # Added 2024-04-19
+  vlock = throw "'vlock' has been removed due to lack of upstream maintenance"; # Added 2025-08-30
   vmware-horizon-client = throw "'vmware-horizon-client' has been renamed to 'omnissa-horizon-client'"; # Added 2025-04-24
   vocal = throw "'vocal' has been archived upstream. Consider using 'gnome-podcasts' or 'kasts' instead."; # Added 2025-04-12
   void = throw "'void' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
