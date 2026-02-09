From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] dovecot_pigeonhole: fix build on darwin
Date: Mon, 09 Feb 2026 09:59:52 +0000
Message-ID: <488676.patch.40446eb2fab7@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676/commits/40446eb2fab734d7a0a8523b647e242694bff728
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dovecot_pigeonhole/generic.nix   | 16 +++++++++++++++-
 .../do/dovecot_pigeonhole/max_lookup_size.patch  | 11 +++++++++++
 2 files changed, 26 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/do/dovecot_pigeonhole/max_lookup_size.patch

diff --git a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
index c49aa382b0b1..f3e643bf4188 100644
--- a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
+++ b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
@@ -11,12 +11,15 @@
   fetchzip,
   dovecot,
   openssl,
+  libstemmer,
+  perl,
   withLDAP ? true,
   cyrus_sasl,
   openldap,
 }:
 let
   dovecotMajorMinor = lib.versions.majorMinor dovecot.version;
+  isCurrentOnDarwin = lib.strings.versionAtLeast version "2.4" && stdenv.hostPlatform.isDarwin;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dovecot-pigeonhole";
@@ -30,12 +33,19 @@ stdenv.mkDerivation (finalAttrs: {
     inherit hash;
   };
 
-  patches = patches fetchpatch;
+  patches = patches fetchpatch ++ lib.optional isCurrentOnDarwin ./max_lookup_size.patch;
+
+  postPatch = lib.optionalString isCurrentOnDarwin ''
+    patchShebangs src/plugins/settings/settings-get.pl
+  '';
+
+  nativeBuildInputs = lib.optional isCurrentOnDarwin perl;
 
   buildInputs = [
     dovecot
     openssl
   ]
+  ++ lib.optional isCurrentOnDarwin libstemmer
   ++ lib.optionals withLDAP [
     cyrus_sasl
     openldap
@@ -57,6 +67,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withLDAP "--with-ldap";
 
+  preBuild = lib.optionalString (lib.strings.versionOlder version "2.4" && stdenv.isDarwin) ''
+    export NIX_LDFLAGS="$NIX_LDFLAGS -undefined dynamic_lookup"
+  '';
+
   enableParallelBuilding = true;
 
   meta = {
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/max_lookup_size.patch b/pkgs/by-name/do/dovecot_pigeonhole/max_lookup_size.patch
new file mode 100644
index 000000000000..e1168a8f400c
--- /dev/null
+++ b/pkgs/by-name/do/dovecot_pigeonhole/max_lookup_size.patch
@@ -0,0 +1,11 @@
+--- a/src/lib-sieve/plugins/extlists/ext-extlists-settings.h
++++ b/src/lib-sieve/plugins/extlists/ext-extlists-settings.h
+@@ -12,7 +12,7 @@
+ 
+ 	const char *name;
+ 	/* Maximum size of lookup value */
+-	size_t max_lookup_size;
++	uoff_t max_lookup_size;
+ 
+ 	struct {
+ 		const char *name;
