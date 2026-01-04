From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libpqxx: explain comment about failing test further
Date: Sun, 04 Jan 2026 20:22:24 +0000
Message-ID: <476936.patch.ec95d1c590a3@nixpkgs.nixlore.dev>
In-Reply-To: <476936@nixpkgs.nixlore.dev>
References: <476936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476936/commits/ec95d1c590a32be98d690ba6b7b3e8278a107895
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpqxx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index e0ca4715cf4b..40da3360b811 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -46,7 +46,7 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs ./tools/splitconfig.py
 
-    # Disable some tests that always fail -- unclear why.
+    # Disable some tests that always fail -- our postgresqlTestHook initializes the database with the default (ASCII) encoding.
     substituteInPlace test/unit/test_stream_from.cxx \
       --replace-fail "PQXX_REGISTER_TEST(test_stream_from_parses_awkward_strings);" ""
     substituteInPlace test/unit/test_stream_query.cxx \
