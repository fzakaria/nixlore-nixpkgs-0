From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfs-utils: use checked substitutions and drop modprobedir
Date: Sat, 24 Oct 2026 01:26:05 +0000
Message-ID: <578124.patch.cbb6e35c0e4a@nixpkgs.nixlore.dev>
In-Reply-To: <578124@nixpkgs.nixlore.dev>
References: <578124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578124/commits/cbb6e35c0e4a49a4687cbb6b4f4d603f8fb7d56b
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make configure and install-time substitutions fail if their expected upstream text changes, and remove the unsupported modprobedir option.

Validation: the package-clean build passed and installed ELF .text comparisons were equal.

Assisted-by: OpenAI Codex (GPT-6)
Assisted-by: OpenAI Codex (GPT-6 Luna)
---
 pkgs/by-name/nf/nfs-utils/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index f99cab7fb68f..6d578253947c 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -91,8 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure = ''
     substituteInPlace configure \
-      --replace '$dir/include/gssapi' ${lib.getDev libkrb5}/include/gssapi \
-      --replace '$dir/bin/krb5-config' ${lib.getDev libkrb5}/bin/krb5-config
+      --replace-fail '$dir/include/gssapi' ${lib.getDev libkrb5}/include/gssapi \
+      --replace-fail '$dir/bin/krb5-config' ${lib.getDev libkrb5}/bin/krb5-config
   '';
 
   configureFlags = [
@@ -104,7 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-libmount-mount"
     "--with-pluginpath=${placeholder "lib"}/lib/libnfsidmap" # this installs libnfsidmap
     "--with-rpcgen=${buildPackages.rpcsvc-proto}/bin/rpcgen"
-    "--with-modprobedir=${placeholder "out"}/etc/modprobe.d"
     (
       if enableSystemd then
         "--with-systemd=${placeholder "out"}/etc/systemd/system"
@@ -136,10 +135,10 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i "s,^PATH=.*,PATH=$out/bin:${statdPath}," utils/statd/start-statd
 
     substituteInPlace systemd/nfs-utils.service \
-      --replace "/bin/true" "${coreutils}/bin/true"
+      --replace-fail "/bin/true" "${coreutils}/bin/true"
 
     substituteInPlace tools/nfsrahead/Makefile.in systemd/Makefile.in \
-      --replace "/usr/lib/udev/rules.d/" "$out/lib/udev/rules.d/"
+      --replace-fail "/usr/lib/udev/rules.d/" "$out/lib/udev/rules.d/"
 
     substituteInPlace utils/mount/Makefile.in \
       --replace-fail "chmod 4711" "chmod 0711"
