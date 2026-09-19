From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] typedb packages: cargo-level test flags via cargoTestFlags
Date: Sat, 19 Sep 2026 23:13:18 +0000
Message-ID: <565068.patch.1b1716ac3aee@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/1b1716ac3aee32d9ace470c2ead394b05d8e6526
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typedb-console/package.nix | 5 +++--
 pkgs/by-name/ty/typedb/package.nix         | 5 +++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ty/typedb-console/package.nix b/pkgs/by-name/ty/typedb-console/package.nix
index 2a7a2a3fcdb1..55e0f02f9912 100644
--- a/pkgs/by-name/ty/typedb-console/package.nix
+++ b/pkgs/by-name/ty/typedb-console/package.nix
@@ -56,8 +56,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doCheck = true;
   # Bin unit tests only: the package has no lib target, and the repo's
-  # integration tests need a running server.
-  checkFlags = [
+  # integration tests need a running server. cargoTestFlags (not
+  # checkFlags: those land after `--` as test-binary args).
+  cargoTestFlags = [
     "--workspace"
     "--bins"
   ];
diff --git a/pkgs/by-name/ty/typedb/package.nix b/pkgs/by-name/ty/typedb/package.nix
index 726b38101c7a..3067aeda096e 100644
--- a/pkgs/by-name/ty/typedb/package.nix
+++ b/pkgs/by-name/ty/typedb/package.nix
@@ -79,9 +79,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # (covered by the smoke tests), and the steps/http_steps behaviour-test
   # helpers, whose `bdd` imports postdate the pinned protocol 3.12.0
   # (upstream tests those through Bazel, not cargo). Process-spawning
-  # integration suites stay out for the same reason.
+  # integration suites stay out for the same reason. cargoTestFlags (not
+  # checkFlags: those land after `--` as test-binary args).
   doCheck = true;
-  checkFlags = [
+  cargoTestFlags = [
     "--workspace"
     "--exclude"
     "typedb_server_bin"
