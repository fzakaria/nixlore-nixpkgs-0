From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] typedb packages: scope unit gates around stale test helpers
Date: Sat, 19 Sep 2026 23:13:17 +0000
Message-ID: <565068.patch.300e1419b674@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/300e1419b67431caf40df2ea98cb0bb268ac3dc5
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typedb-console/package.nix |  4 +++-
 pkgs/by-name/ty/typedb/package.nix         | 15 ++++++++++++---
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ty/typedb-console/package.nix b/pkgs/by-name/ty/typedb-console/package.nix
index c1b8bf5515dd..2a7a2a3fcdb1 100644
--- a/pkgs/by-name/ty/typedb-console/package.nix
+++ b/pkgs/by-name/ty/typedb-console/package.nix
@@ -55,8 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   doCheck = true;
+  # Bin unit tests only: the package has no lib target, and the repo's
+  # integration tests need a running server.
   checkFlags = [
-    "--lib"
+    "--workspace"
     "--bins"
   ];
 
diff --git a/pkgs/by-name/ty/typedb/package.nix b/pkgs/by-name/ty/typedb/package.nix
index e3f7ca4d0302..726b38101c7a 100644
--- a/pkgs/by-name/ty/typedb/package.nix
+++ b/pkgs/by-name/ty/typedb/package.nix
@@ -75,11 +75,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     EOF
   '';
 
-  # Unit suites only: lib/bins are hermetic, while the process-spawning
-  # integration suites (assembly, behaviour, crash recovery) need excluded
-  # infrastructure. Narrowed with evidence from remote builds.
+  # Unit suites only: member libs are hermetic. Excluded: the root binary
+  # (covered by the smoke tests), and the steps/http_steps behaviour-test
+  # helpers, whose `bdd` imports postdate the pinned protocol 3.12.0
+  # (upstream tests those through Bazel, not cargo). Process-spawning
+  # integration suites stay out for the same reason.
   doCheck = true;
   checkFlags = [
+    "--workspace"
+    "--exclude"
+    "typedb_server_bin"
+    "--exclude"
+    "steps"
+    "--exclude"
+    "http_steps"
     "--lib"
     "--bins"
   ];
