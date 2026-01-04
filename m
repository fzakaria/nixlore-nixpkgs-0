From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libpqxx: enable tests, enable structuredAttrs
Date: Sun, 04 Jan 2026 20:22:23 +0000
Message-ID: <476936.patch.70087758fbc4@nixpkgs.nixlore.dev>
In-Reply-To: <476936@nixpkgs.nixlore.dev>
References: <476936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476936/commits/70087758fbc4c41d9df13e67c13254294c9d0056
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately results in a build failure because of a crash during/after testing.
This seems to be related to the GCC15 update.
See https://github.com/NixOS/nixpkgs/issues/476278#issuecomment-3707019066
and https://github.com/jtv/libpqxx/issues/1015
for more background.

Some tests keep failing and it isn't obvious to me how to ensure
postgresql uses a different (client) encoding. So they are disabled for now.
---
 pkgs/by-name/li/libpqxx/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index b13527481bc6..e0ca4715cf4b 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -5,6 +5,9 @@
   fetchFromGitHub,
   libpq,
   python3,
+  postgresql,
+  postgresqlTestHook,
+  autoreconfHook,
 }:
 
 # Work around issue reported in https://github.com/NixOS/nixpkgs/issues/476278.
@@ -26,6 +29,8 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    # Needed because Makefile.am is patched to disable the tools/lint test.
+    autoreconfHook
     python3
   ];
 
@@ -33,8 +38,26 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
     libpq
   ];
 
+  nativeCheckInputs = [
+    postgresql
+    postgresqlTestHook
+  ];
+
   postPatch = ''
     patchShebangs ./tools/splitconfig.py
+
+    # Disable some tests that always fail -- unclear why.
+    substituteInPlace test/unit/test_stream_from.cxx \
+      --replace-fail "PQXX_REGISTER_TEST(test_stream_from_parses_awkward_strings);" ""
+    substituteInPlace test/unit/test_stream_query.cxx \
+      --replace-fail "PQXX_REGISTER_TEST(test_stream_parses_awkward_strings);" ""
+
+    # Disable linting step for tests, it tries to install packages with pip.
+    substituteInPlace Makefile.am \
+      --replace-fail "TESTS = tools/lint" ""
+
+    # Needed for autoreconfHook
+    patchShebangs tools/*.py
   '';
 
   configureFlags = [
@@ -42,6 +65,12 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
     "--enable-shared"
   ];
 
+  doCheck = true;
+
+  enableParallelBuilding = true;
+
+  __structuredAttrs = true;
+
   strictDeps = true;
 
   meta = {
