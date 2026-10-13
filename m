From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] netbsd: fix libcrypt and librpcsvc sources on 11.0
Date: Tue, 13 Oct 2026 18:40:45 +0000
Message-ID: <573715.patch.b55071213dce@nixpkgs.nixlore.dev>
In-Reply-To: <573715@nixpkgs.nixlore.dev>
References: <573715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573715/commits/b55071213dcec04c5590805646ded1a71ef3bb87
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two more places where 11.0 needs something 9.2 did not.

`libcrypt` grew an argon2 password hash, implemented by the vendored
`phc-winner-argon2` under `external/apache2/argon2`. Its Makefile reaches
those sources through `.PATH`, so without them in the filtered tree the
build stops at `don't know how to make argon2.c`.

`librpcsvc` needs `RPCGEN_CPP`. `rpcgen` shells out to a C preprocessor,
and 11.0 defaults that to `/usr/bin/clang-cpp`, which does not exist
here. It fails *softly*: the generated stubs come out empty, so the
library still builds and links, and the first sign of trouble is NetBSD's
own expected-symbol check, at which point 283 symbols are missing and
none are extra:

    librpcsvc.so.1.0: error: actual symbols differ from expected symbols

`include` already passes this flag; librpcsvc needs it for the same
reason. It has to name the *build* compiler, since `rpcgen` runs here and
the cross gcc installs only target-prefixed binaries, so it has no plain
`cpp`.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/os-specific/bsd/netbsd/pkgs/libcrypt.nix  |  6 ++++++
 pkgs/os-specific/bsd/netbsd/pkgs/librpcsvc.nix | 18 +++++++++++++++++-
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/libcrypt.nix b/pkgs/os-specific/bsd/netbsd/pkgs/libcrypt.nix
index f51dec0f68af..52557a9011a1 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/libcrypt.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/libcrypt.nix
@@ -3,6 +3,12 @@
 mkDerivation {
   path = "lib/libcrypt";
 
+  # 11.0 grew an argon2 password hash, implemented by the vendored
+  # `phc-winner-argon2`. The Makefile reaches those sources through `.PATH`,
+  # so they have to be present in the filtered tree; otherwise the build stops
+  # at `don't know how to make argon2.c`.
+  extraPaths = [ "external/apache2/argon2" ];
+
   libcMinimal = true;
 
   outputs = [
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/librpcsvc.nix b/pkgs/os-specific/bsd/netbsd/pkgs/librpcsvc.nix
index 60609ed134fb..e8a531ac2ae6 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/librpcsvc.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/librpcsvc.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  buildPackages,
   mkDerivation,
   defaultMakeFlags,
   bsdSetupHook,
@@ -33,7 +34,22 @@ mkDerivation {
     statHook
   ];
 
-  makeFlags = defaultMakeFlags ++ [ "INCSDIR=$(dev)/include/rpcsvc" ];
+  makeFlags = defaultMakeFlags ++ [
+    "INCSDIR=$(dev)/include/rpcsvc"
+    # `rpcgen` shells out to a C preprocessor, and 11.0 defaults that to
+    # `/usr/bin/clang-cpp`, which does not exist here. It fails *softly*: the
+    # generated stubs come out empty, so the library builds and links but
+    # exports none of its symbols, and the first sign of trouble is NetBSD's
+    # own expected-symbol check much later:
+    #
+    #     librpcsvc.so.1.0: error: actual symbols differ from expected symbols
+    #
+    # `include` already passes this; librpcsvc needs it for the same reason.
+    #
+    # It has to be the *build* compiler: `rpcgen` runs here, and the cross gcc
+    # installs only target-prefixed binaries, so it has no plain `cpp`.
+    "RPCGEN_CPP=${buildPackages.stdenv.cc.cc}/bin/cpp"
+  ];
 
   meta.platforms = lib.platforms.netbsd;
 }
