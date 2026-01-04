From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libpqxx: re-enable tests that use UTF8
Date: Sun, 04 Jan 2026 20:22:26 +0000
Message-ID: <476936.patch.e22ded9d9fb3@nixpkgs.nixlore.dev>
In-Reply-To: <476936@nixpkgs.nixlore.dev>
References: <476936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476936/commits/e22ded9d9fb3c44c3577a6a90cb80f5c608f75fb
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The postgresqlTestHook is updated in https://github.com/NixOS/nixpkgs/pull/479043.
No need to disable these tests anymore.
---
 pkgs/by-name/li/libpqxx/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index 2f07e7c17b6a..4eff4a03f24e 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -44,12 +44,6 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    # Disable some tests that always fail -- our postgresqlTestHook initializes the database with the default (ASCII) encoding.
-    substituteInPlace test/unit/test_stream_from.cxx \
-      --replace-fail "PQXX_REGISTER_TEST(test_stream_from_parses_awkward_strings);" ""
-    substituteInPlace test/unit/test_stream_query.cxx \
-      --replace-fail "PQXX_REGISTER_TEST(test_stream_parses_awkward_strings);" ""
-
     # Disable linting step for tests, it tries to install packages with pip.
     substituteInPlace Makefile.am \
       --replace-fail "TESTS = tools/lint" ""
