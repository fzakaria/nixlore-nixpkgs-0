From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] nullmailer: refactor and move to pkgs/by-name
Date: Wed, 18 Feb 2026 23:03:38 +0000
Message-ID: <491903.patch.c7a1723bc16d@nixpkgs.nixlore.dev>
In-Reply-To: <491903@nixpkgs.nixlore.dev>
References: <491903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491903/commits/c7a1723bc16def1c166da6b9361e5020f360d715
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nullmailer/package.nix   | 55 ++++++++++++++++++++++
 pkgs/servers/mail/nullmailer/default.nix | 58 ------------------------
 pkgs/top-level/all-packages.nix          |  4 --
 3 files changed, 55 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/nu/nullmailer/package.nix
 delete mode 100644 pkgs/servers/mail/nullmailer/default.nix

diff --git a/pkgs/by-name/nu/nullmailer/package.nix b/pkgs/by-name/nu/nullmailer/package.nix
new file mode 100644
index 000000000000..08a6333df655
--- /dev/null
+++ b/pkgs/by-name/nu/nullmailer/package.nix
@@ -0,0 +1,55 @@
+{
+  gccStdenv,
+  fetchurl,
+  lib,
+  tls ? true,
+  gnutls,
+}:
+
+gccStdenv.mkDerivation (finalAttrs: {
+  version = "2.2";
+  pname = "nullmailer";
+
+  src = fetchurl {
+    url = "https://untroubled.org/nullmailer/nullmailer-${finalAttrs.version}.tar.gz";
+    sha256 = "0md8cf90fl2yf3zh9njjy42a673v4j4ygyq95xg7fzkygdigm1lq";
+  };
+
+  buildInputs = lib.optional tls gnutls;
+
+  configureFlags = [
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+  ]
+  ++ lib.optional tls "--enable-tls";
+
+  installFlags = [ "DESTDIR=$(out)" ];
+
+  # We have to remove the ''var'' directory, since nix can't handle named pipes
+  # and we can't use it in the store anyway. Same for ''etc''.
+  # The second line is need, because the installer of nullmailer will copy its
+  # own prepared version of ''etc'' and ''var'' and also uses the prefix path (configure phase)
+  # for hardcoded absolute references to its own binary farm, e.g. sendmail binary is
+  # calling nullmailer-inject binary. Since we can't configure inside the store of
+  # the derivation we need both directories in the root, but don't want to put them there
+  # during install, hence we have to fix mumbling inside the install directory.
+  # This is kind of a hack, but the only way I know of, yet.
+  postInstall = ''
+    rm -rf $out/var/ $out/etc/
+    mv $out/$out/* $out/
+    rmdir $out/$out
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "http://untroubled.org/nullmailer/";
+    description = ''
+      A sendmail/qmail/etc replacement MTA for hosts which relay to a fixed set of smart relays.
+      It is designed to be simple to configure, secure, and easily extendable.
+    '';
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/servers/mail/nullmailer/default.nix b/pkgs/servers/mail/nullmailer/default.nix
deleted file mode 100644
index bd5a7ae90918..000000000000
--- a/pkgs/servers/mail/nullmailer/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  lib,
-  tls ? true,
-  gnutls ? null,
-}:
-
-assert tls -> gnutls != null;
-
-stdenv.mkDerivation rec {
-
-  version = "2.2";
-  pname = "nullmailer";
-
-  src = fetchurl {
-    url = "https://untroubled.org/nullmailer/nullmailer-${version}.tar.gz";
-    sha256 = "0md8cf90fl2yf3zh9njjy42a673v4j4ygyq95xg7fzkygdigm1lq";
-  };
-
-  buildInputs = lib.optional tls gnutls;
-
-  configureFlags = [
-    "--sysconfdir=/etc"
-    "--localstatedir=/var"
-  ]
-  ++ lib.optional tls "--enable-tls";
-
-  installFlags = [ "DESTDIR=$(out)" ];
-
-  # We have to remove the ''var'' directory, since nix can't handle named pipes
-  # and we can't use it in the store anyway. Same for ''etc''.
-  # The second line is need, because the installer of nullmailer will copy its
-  # own prepared version of ''etc'' and ''var'' and also uses the prefix path (configure phase)
-  # for hardcoded absolute references to its own binary farm, e.g. sendmail binary is
-  # calling nullmailer-inject binary. Since we can't configure inside the store of
-  # the derivation we need both directories in the root, but don't want to put them there
-  # during install, hence we have to fix mumbling inside the install directory.
-  # This is kind of a hack, but the only way I know of, yet.
-  postInstall = ''
-    rm -rf $out/var/ $out/etc/
-    mv $out/$out/* $out/
-    rmdir $out/$out
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "http://untroubled.org/nullmailer/";
-    description = ''
-      A sendmail/qmail/etc replacement MTA for hosts which relay to a fixed set of smart relays.
-      It is designed to be simple to configure, secure, and easily extendable.
-    '';
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 673e6810e21f..f047adde47b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9230,10 +9230,6 @@ with pkgs;
     '';
   };
 
-  nullmailer = callPackage ../servers/mail/nullmailer {
-    stdenv = gccStdenv;
-  };
-
   openmoji-color = callPackage ../data/fonts/openmoji { fontFormats = [ "glyf_colr_0" ]; };
 
   openmoji-black = callPackage ../data/fonts/openmoji { fontFormats = [ "glyf" ]; };
