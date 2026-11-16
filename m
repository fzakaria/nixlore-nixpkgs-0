From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] dyalog: fix HTMLRenderer
Date: Mon, 16 Nov 2026 13:01:21 +0000
Message-ID: <589001.patch.f9eefd264bf9@nixpkgs.nixlore.dev>
In-Reply-To: <589001@nixpkgs.nixlore.dev>
References: <589001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589001/commits/f9eefd264bf9a94f2d83ae862ad72446fc942334
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With nixpkgs' glibc, ⎕WC'HTMLRenderer' failed with a LIMIT ERROR
because dlopen() of htmlrenderer.so failed: "libcef.so: cannot allocate
memory in static TLS block". libcef.so needs 1504 bytes of initial-exec
TLS, the default static TLS surplus is 1520 bytes, and the other
libraries take their share first. Raise glibc.rtld.optional_static_tls.

Also add the GTK and gsettings-desktop-schemas schemas to XDG_DATA_DIRS,
which GTK otherwise fails to find, and add a passthru test that creates
an HTMLRenderer under xvfb-run.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/dy/dyalog/package.nix | 37 +++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
index f77b96ce637d..285ac3052529 100644
--- a/pkgs/by-name/dy/dyalog/package.nix
+++ b/pkgs/by-name/dy/dyalog/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchurl,
+  runCommand,
+  xvfb-run,
 
   config,
   acceptLicense ? config.dyalog.acceptLicense or false,
@@ -17,6 +19,8 @@
   dotnetSupport ? false,
 
   alsa-lib,
+  glib,
+  gsettings-desktop-schemas,
   gtk3,
   libdrm,
   libGL,
@@ -35,7 +39,15 @@
 let
   dyalogHome = "$out/lib/dyalog";
 
-  makeWrapperArgs = lib.optional dotnetSupport "--set DOTNET_ROOT ${dotnetCorePackages.runtime_10_0}/share/dotnet";
+  makeWrapperArgs =
+    lib.optional dotnetSupport "--set DOTNET_ROOT ${dotnetCorePackages.runtime_10_0}/share/dotnet"
+    ++ lib.optionals htmlRendererSupport [
+      # libcef.so needs 1504 bytes of initial-exec TLS. With the default static TLS surplus
+      # (1520 bytes) dlopen() fails once our other libraries have taken their share, and
+      # ⎕WC'HTMLRenderer' signals a LIMIT ERROR. Measured: 1536 is too small, 2048 works.
+      "--prefix GLIBC_TUNABLES : glibc.rtld.optional_static_tls=4096"
+      "--prefix XDG_DATA_DIRS : ${glib.getSchemaDataDirPath gtk3}:${glib.getSchemaDataDirPath gsettings-desktop-schemas}"
+    ];
 
   maplWrapperArgs = makeWrapperArgs ++ [
     "--suffix PATH : ${
@@ -101,6 +113,29 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = ./update.sh;
 
+  passthru.tests = lib.optionalAttrs htmlRendererSupport {
+    htmlRenderer =
+      runCommand "dyalog-htmlrenderer-test"
+        {
+          nativeBuildInputs = [
+            finalAttrs.finalPackage
+            xvfb-run
+          ];
+        }
+        ''
+          export HOME=$(mktemp -d)
+          cat > test.apls <<'EOF'
+          'h'⎕WC'HTMLRenderer'('HTML' '<h1>test</h1>')
+          ⎕←h.Type
+          ⎕EX'h'
+          EOF
+          # Exit status ignored: dyalog sometimes segfaults while tearing down CEF (1 of 20 runs), also on stock Ubuntu
+          timeout -k 5 120 xvfb-run -a dyalog -script test.apls > output 2>&1 || true
+          tr '\r' '\n' < output | grep -qx HTMLRenderer || { cat output; exit 1; }
+          touch $out
+        '';
+  };
+
   src =
     assert !acceptLicense -> throw licenseDisclaimer;
     assert htmlRendererSupport && isAarch -> throw htmlRendererNotOnAarch;
