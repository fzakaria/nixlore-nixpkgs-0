From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libesmtp: fix build on darwin
Date: Thu, 12 Nov 2026 20:45:22 +0000
Message-ID: <587366.patch.cafb97500ba2@nixpkgs.nixlore.dev>
In-Reply-To: <587366@nixpkgs.nixlore.dev>
References: <587366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587366/commits/cafb97500ba22226d2a37c33e01d8eb2a52f4e46
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- _POSIX_C_SOURCE hides strlcpy in the macOS headers, while meson
  detects it as available and skips the fallback prototype; define
  _DARWIN_C_SOURCE, as is already done with _DEFAULT_SOURCE on glibc.
- ld64 does not support --version-script; export the same public
  symbols with -exported_symbol instead.
- The SASL plugin loader hardcodes the .so extension, but the plugins
  are built as .dylib on Darwin, so authentication would silently fail.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../li/libesmtp/darwin-exported-symbols.patch     | 15 +++++++++++++++
 pkgs/by-name/li/libesmtp/package.nix              | 12 ++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/li/libesmtp/darwin-exported-symbols.patch

diff --git a/pkgs/by-name/li/libesmtp/darwin-exported-symbols.patch b/pkgs/by-name/li/libesmtp/darwin-exported-symbols.patch
new file mode 100644
index 000000000000..32085806d137
--- /dev/null
+++ b/pkgs/by-name/li/libesmtp/darwin-exported-symbols.patch
@@ -0,0 +1,15 @@
+--- a/meson.build
++++ b/meson.build
+@@ -205,6 +205,12 @@
+ 
+ mapfile = 'libesmtp.map'
+ vflag = '-Wl,--version-script,@0@/@1@'.format(meson.current_source_dir(), mapfile)
++if host_machine.system() == 'darwin'
++  # ld64 does not support --version-script
++  vflag = ['-Wl,-exported_symbol,_smtp_*',
++	   '-Wl,-exported_symbol,__smtp_*',
++	   '-Wl,-exported_symbol,_auth_*']
++endif
+ 
+ lib = library('esmtp', sources,
+ 	      link_args : vflag, link_depends : mapfile,
diff --git a/pkgs/by-name/li/libesmtp/package.nix b/pkgs/by-name/li/libesmtp/package.nix
index 6f1e287fa312..4ac9b9a7db04 100644
--- a/pkgs/by-name/li/libesmtp/package.nix
+++ b/pkgs/by-name/li/libesmtp/package.nix
@@ -19,8 +19,20 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [ openssl ];
 
+  patches = [
+    # ld64 on Darwin does not support --version-script, use -exported_symbol
+    ./darwin-exported-symbols.patch
+  ];
+
+  # _POSIX_C_SOURCE hides strlcpy, which meson detects as available
   mesonFlags = lib.optional (stdenv.hostPlatform.libc == "glibc") "-Dc_args=-D_DEFAULT_SOURCE";
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # Same strlcpy issue as above; also make the SASL plugin loader look
+    # for .dylib instead of the hardcoded .so
+    NIX_CFLAGS_COMPILE = "-D_DARWIN_C_SOURCE -DDLEXT=\".dylib\"";
+  };
+
   src = fetchFromGitHub {
     owner = "libesmtp";
     repo = "libESMTP";
