From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nfs-utils: make systemd dependency optional
Date: Sat, 22 Aug 2026 00:15:19 +0000
Message-ID: <555251.patch.7b2ce2b21c35@nixpkgs.nixlore.dev>
In-Reply-To: <555251@nixpkgs.nixlore.dev>
References: <555251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555251/commits/7b2ce2b21c35abaaedf2a11a111f0edcbeeac256
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfs-utils/package.nix | 49 +++++++++++++++++----------
 1 file changed, 32 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index 472b345bec6d..ebb24838f19b 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -28,14 +28,19 @@
   udevCheckHook,
   enablePython ? true,
   enableLdap ? true,
+  enableSystemd ? true,
 }:
 
 let
-  statdPath = lib.makeBinPath [
-    systemdMinimal
-    util-linux
-    coreutils
-  ];
+  statdPath = lib.makeBinPath (
+    [
+      util-linux
+      coreutils
+    ]
+    ++ lib.optionals enableSystemd [
+      systemdMinimal
+    ]
+  );
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -96,11 +101,16 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-svcgss"
     "--with-statedir=/var/lib/nfs"
     "--with-krb5=${lib.getLib libkrb5}"
-    "--with-systemd=${placeholder "out"}/etc/systemd/system"
     "--enable-libmount-mount"
     "--with-pluginpath=${placeholder "lib"}/lib/libnfsidmap" # this installs libnfsidmap
     "--with-rpcgen=${buildPackages.rpcsvc-proto}/bin/rpcgen"
     "--with-modprobedir=${placeholder "out"}/etc/modprobe.d"
+    (
+      if enableSystemd then
+        "--with-systemd=${placeholder "out"}/etc/systemd/system"
+      else
+        "--without-systemd"
+    )
   ]
   ++ lib.optional enableLdap "--enable-ldap";
 
@@ -139,6 +149,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     "sbindir=$(out)/bin"
+  ]
+  ++ lib.optionals enableSystemd [
     "generator_dir=$(out)/etc/systemd/system-generators"
   ];
 
@@ -153,20 +165,23 @@ stdenv.mkDerivation (finalAttrs: {
     "lib"
     "libexec"
     "bin"
+  ]
+  ++ lib.optionals enableSystemd [
     "etc/systemd/system-generators"
   ];
 
-  postInstall = ''
-    # Not used on NixOS
-    sed -i \
-      -e "s,/sbin/modprobe,${kmod}/bin/modprobe,g" \
-      -e "s,/usr/sbin,$out/bin,g" \
-      $out/etc/systemd/system/*
-  ''
-  + lib.optionalString (!enablePython) ''
-    # Remove all scripts that require python (currently mountstats and nfsiostat)
-    grep -l /usr/bin/python $out/bin/* | xargs -I {} rm -v {}
-  '';
+  postInstall =
+    lib.optionalString enableSystemd ''
+      # Not used on NixOS
+      sed -i \
+        -e "s,/sbin/modprobe,${kmod}/bin/modprobe,g" \
+        -e "s,/usr/sbin,$out/bin,g" \
+        $out/etc/systemd/system/*
+    ''
+    + lib.optionalString (!enablePython) ''
+      # Remove all scripts that require python (currently mountstats and nfsiostat)
+      grep -l /usr/bin/python $out/bin/* | xargs -I {} rm -v {}
+    '';
 
   # One test fails on mips.
   # doCheck = !stdenv.hostPlatform.isMips;
