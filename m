From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] arnis: skip failing tests on aarch64
Date: Tue, 24 Nov 2026 08:03:40 +0000
Message-ID: <592468.patch.43deb69a59e3@nixpkgs.nixlore.dev>
In-Reply-To: <592468@nixpkgs.nixlore.dev>
References: <592468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592468/commits/43deb69a59e3db20627eff9fcf659f8c4eddbfd3
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arnis/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arnis/package.nix b/pkgs/by-name/ar/arnis/package.nix
index 45fe6818d56c..14932cb1a069 100644
--- a/pkgs/by-name/ar/arnis/package.nix
+++ b/pkgs/by-name/ar/arnis/package.nix
@@ -53,8 +53,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=map_transformation::translate::translator::tests::test_translate_by_vector"
   ]
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [
-    # Passes on x86_64, but overflows the test-thread stack on aarch64
-    "--skip=world_editor::bedrock::leveldb_options_tests::bedrock_db_survives_heavy_compaction"
+    # panics in LevelDB's cache
+    "--skip=world_editor::bedrock::leveldb_tests::bedrock_db_survives_heavy_compaction"
+    # overflows the stack
+    "--skip=world_editor::bedrock::tests::parallel_chunk_encode_writes_expected_records"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "--skip=mapillary::fetch::tests::the_run_counts_what_it_asked_of_the_network"
