From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] shishi: refactor and move to pkgs/by-name
Date: Mon, 02 Feb 2026 01:31:06 +0000
Message-ID: <486114.patch.677f75b845fc@nixpkgs.nixlore.dev>
In-Reply-To: <486114@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114/commits/677f75b845fc932432f08d8d27876e837f6918e2
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/sh/shishi/package.nix | 89 +++++++++++++++++++++++++++++
 pkgs/servers/shishi/default.nix    | 92 ------------------------------
 pkgs/top-level/all-packages.nix    |  5 --
 3 files changed, 89 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/by-name/sh/shishi/package.nix
 delete mode 100644 pkgs/servers/shishi/default.nix

diff --git a/pkgs/by-name/sh/shishi/package.nix b/pkgs/by-name/sh/shishi/package.nix
new file mode 100644
index 000000000000..71b3c96b2477
--- /dev/null
+++ b/pkgs/by-name/sh/shishi/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  libgcrypt,
+  libgpg-error,
+  libtasn1,
+
+  # Optional Dependencies
+  usePam ? lib.meta.availableOn stdenv.hostPlatform pam && stdenv.hostPlatform.isLinux,
+  pam,
+  useLibidn ? lib.meta.availableOn stdenv.hostPlatform libidn,
+  libidn,
+  useGnutls ? lib.meta.availableOn stdenv.hostPlatform gnutls,
+  gnutls,
+}:
+
+let
+  inherit (lib) enableFeature withFeature optionalString;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "shishi";
+  version = "1.0.3";
+
+  src = fetchurl {
+    url = "mirror://gnu/shishi/shishi-${finalAttrs.version}.tar.gz";
+    hash = "sha256-lXmP/RLdAaT4jgMR7gPKSibly05ekFmkDk/E2fKRfpI=";
+  };
+
+  separateDebugInfo = true;
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    libgcrypt
+    libgpg-error
+    libtasn1
+    # TODO use lib.optional instead of setting packages to null
+    (if usePam then pam else null)
+    (if useLibidn then libidn else null)
+    (if useGnutls then gnutls else null)
+  ];
+
+  configureFlags = [
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+    (enableFeature true "libgcrypt")
+    (enableFeature usePam "pam")
+    (enableFeature true "ipv6")
+    (withFeature useLibidn "stringprep")
+    (enableFeature useGnutls "starttls")
+    (enableFeature true "des")
+    (enableFeature true "3des")
+    (enableFeature true "aes")
+    (enableFeature true "md")
+    (enableFeature false "null")
+    (enableFeature true "arcfour")
+  ];
+
+  env.NIX_CFLAGS_COMPILE = optionalString stdenv.hostPlatform.isDarwin "-DBIND_8_COMPAT";
+
+  doCheck = true;
+
+  installFlags = [ "sysconfdir=\${out}/etc" ];
+
+  # Fix *.la files
+  postInstall = ''
+    sed -i $out/lib/libshi{sa,shi}.la \
+  ''
+  + optionalString useLibidn ''
+    -e 's,\(-lidn\),-L${libidn.out}/lib \1,' \
+  ''
+  + optionalString useGnutls ''
+    -e 's,\(-lgnutls\),-L${gnutls.out}/lib \1,' \
+  ''
+  + ''
+    -e 's,\(-lgcrypt\),-L${libgcrypt.out}/lib \1,' \
+    -e 's,\(-lgpg-error\),-L${libgpg-error.out}/lib \1,' \
+    -e 's,\(-ltasn1\),-L${libtasn1.out}/lib \1,'
+  '';
+
+  meta = {
+    homepage = "https://www.gnu.org/software/shishi/";
+    description = "Implementation of the Kerberos 5 network security system";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ lovek323 ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/servers/shishi/default.nix b/pkgs/servers/shishi/default.nix
deleted file mode 100644
index 79551bfde1ce..000000000000
--- a/pkgs/servers/shishi/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libgcrypt,
-  libgpg-error,
-  libtasn1,
-
-  # Optional Dependencies
-  pam ? null,
-  libidn ? null,
-  gnutls ? null,
-}:
-
-let
-  shouldUsePkg =
-    pkg: if pkg != null && lib.meta.availableOn stdenv.hostPlatform pkg then pkg else null;
-
-  optPam = shouldUsePkg pam;
-  optLibidn = shouldUsePkg libidn;
-  optGnutls = shouldUsePkg gnutls;
-
-  inherit (lib) enableFeature withFeature optionalString;
-in
-stdenv.mkDerivation rec {
-  pname = "shishi";
-  version = "1.0.3";
-
-  src = fetchurl {
-    url = "mirror://gnu/shishi/shishi-${version}.tar.gz";
-    hash = "sha256-lXmP/RLdAaT4jgMR7gPKSibly05ekFmkDk/E2fKRfpI=";
-  };
-
-  separateDebugInfo = true;
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    libgcrypt
-    libgpg-error
-    libtasn1
-    optPam
-    optLibidn
-    optGnutls
-  ];
-
-  configureFlags = [
-    "--sysconfdir=/etc"
-    "--localstatedir=/var"
-    (enableFeature true "libgcrypt")
-    (enableFeature (optPam != null) "pam")
-    (enableFeature true "ipv6")
-    (withFeature (optLibidn != null) "stringprep")
-    (enableFeature (optGnutls != null) "starttls")
-    (enableFeature true "des")
-    (enableFeature true "3des")
-    (enableFeature true "aes")
-    (enableFeature true "md")
-    (enableFeature false "null")
-    (enableFeature true "arcfour")
-  ];
-
-  env.NIX_CFLAGS_COMPILE = optionalString stdenv.hostPlatform.isDarwin "-DBIND_8_COMPAT";
-
-  doCheck = true;
-
-  installFlags = [ "sysconfdir=\${out}/etc" ];
-
-  # Fix *.la files
-  postInstall = ''
-    sed -i $out/lib/libshi{sa,shi}.la \
-  ''
-  + optionalString (optLibidn != null) ''
-    -e 's,\(-lidn\),-L${optLibidn.out}/lib \1,' \
-  ''
-  + optionalString (optGnutls != null) ''
-    -e 's,\(-lgnutls\),-L${optGnutls.out}/lib \1,' \
-  ''
-  + ''
-    -e 's,\(-lgcrypt\),-L${libgcrypt.out}/lib \1,' \
-    -e 's,\(-lgpg-error\),-L${libgpg-error.out}/lib \1,' \
-    -e 's,\(-ltasn1\),-L${libtasn1.out}/lib \1,'
-  '';
-
-  meta = {
-    homepage = "https://www.gnu.org/software/shishi/";
-    description = "Implementation of the Kerberos 5 network security system";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ lovek323 ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94776452030a..a3f9bb405ebb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8703,11 +8703,6 @@ with pkgs;
     sensu-go-cli
     ;
 
-  shishi = callPackage ../servers/shishi {
-    pam = if stdenv.hostPlatform.isLinux then pam else null;
-    # see also openssl, which has/had this same trick
-  };
-
   spacecookie = haskell.lib.compose.justStaticExecutables haskellPackages.spacecookie;
 
   inherit (callPackages ../servers/http/tomcat { })
