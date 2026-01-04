From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libpqxx: group patchShebangs calls together
Date: Sun, 04 Jan 2026 20:22:25 +0000
Message-ID: <476936.patch.828b9645dd1f@nixpkgs.nixlore.dev>
In-Reply-To: <476936@nixpkgs.nixlore.dev>
References: <476936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476936/commits/828b9645dd1f8658db631e8b194b635b2c1b4908
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpqxx/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index 40da3360b811..2f07e7c17b6a 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -44,8 +44,6 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    patchShebangs ./tools/splitconfig.py
-
     # Disable some tests that always fail -- our postgresqlTestHook initializes the database with the default (ASCII) encoding.
     substituteInPlace test/unit/test_stream_from.cxx \
       --replace-fail "PQXX_REGISTER_TEST(test_stream_from_parses_awkward_strings);" ""
@@ -56,6 +54,7 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
     substituteInPlace Makefile.am \
       --replace-fail "TESTS = tools/lint" ""
 
+    patchShebangs ./tools/splitconfig.py
     # Needed for autoreconfHook
     patchShebangs tools/*.py
   '';
