From: "state plumber" <273540141+state-plumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sequoia-chameleon-gnupg: add wrappers to mimic gpg
Date: Tue, 07 Apr 2026 09:29:28 +0000
Message-ID: <507547.patch.ceb5ad8e3243@nixpkgs.nixlore.dev>
In-Reply-To: <507547@nixpkgs.nixlore.dev>
References: <507547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507547/commits/ceb5ad8e3243ade1ad2703d5975faa164224a29a
X-GitHub-Login: state-plumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../se/sequoia-chameleon-gnupg/gpgconf.el     |  3 +++
 .../se/sequoia-chameleon-gnupg/package.nix    | 26 ++++++++++++++++++-
 2 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/by-name/se/sequoia-chameleon-gnupg/gpgconf.el

diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/gpgconf.el b/pkgs/by-name/se/sequoia-chameleon-gnupg/gpgconf.el
new file mode 100755
index 000000000000..ee4d4e4365e8
--- /dev/null
+++ b/pkgs/by-name/se/sequoia-chameleon-gnupg/gpgconf.el
@@ -0,0 +1,3 @@
+#!@execlineb@ -s0
+pipeline -w { @sed@ -e "s|^gpg:OpenPGP:.*/bin/gpg$|gpg:OpenPGP:@out@/bin/gpg|" }
+@gpgconf@ $@
diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
index 25ea9c1591a8..f2bda78b6122 100644
--- a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
+++ b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
@@ -1,12 +1,15 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchFromGitLab,
   pkg-config,
+  makeWrapper,
   nettle,
   openssl,
   sqlite,
+  gnupg,
+  execline,
+  gnused,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -25,6 +28,7 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     rustPlatform.bindgenHook
     pkg-config
+    makeWrapper
   ];
 
   buildInputs = [
@@ -33,6 +37,26 @@ rustPlatform.buildRustPackage rec {
     sqlite
   ];
 
+  postInstall = ''
+    # Wrap to find gpg-agent from GnuPG.
+    makeWrapper $out/bin/gpg-sq $out/bin/gpg \
+      --suffix PATH : ${lib.makeBinPath [ gnupg ]}
+    makeWrapper $out/bin/gpgv-sq $out/bin/gpgv \
+      --suffix PATH : ${lib.makeBinPath [ gnupg ]}
+
+    # Modify the output of gpgconf to resolve gpg to this package.
+    substitute ${./gpgconf.el} $out/bin/gpgconf \
+      --subst-var-by execlineb ${lib.getExe' execline "execlineb"} \
+      --subst-var-by gpgconf ${lib.getExe' gnupg "gpgconf"} \
+      --subst-var-by sed ${lib.getExe' gnused "sed"} \
+      --subst-var out
+
+    # Additional wrappers.
+    chmod +x $out/bin/gpgconf
+    ln -s gpg $out/bin/gpg2
+    ln -s ${lib.getExe' gnupg "gpg"} $out/bin/gpg-g10code
+  '';
+
   # gpgconf: error creating socket directory
   doCheck = false;
 
