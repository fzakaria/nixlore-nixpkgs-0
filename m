From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/path/tests: plumb through correct nix from test-with-nix.nix
Date: Sun, 08 Nov 2026 16:20:29 +0000
Message-ID: <584991.patch.0dc6f5691f66@nixpkgs.nixlore.dev>
In-Reply-To: <584991@nixpkgs.nixlore.dev>
References: <584991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584991/commits/0dc6f5691f66154290118e4b3882ef426328bcb2
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously nixVersions.latest.tests.nixpkgs-lib was testing the stable version,
which we definitely don't expect. Since test-with-nix.nix is also used by lix
it meant that it didn't actually run lib.path tests at all.
---
 lib/path/tests/default.nix  | 4 +++-
 lib/tests/test-with-nix.nix | 3 ++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/lib/path/tests/default.nix b/lib/path/tests/default.nix
index 1d6a55181f9f..43682cb0e742 100644
--- a/lib/path/tests/default.nix
+++ b/lib/path/tests/default.nix
@@ -7,6 +7,8 @@
     inherit system;
   },
   nixVersions ? import ../../tests/nix-for-tests.nix { inherit pkgs; },
+  # Useful override for ../../tests/test-with-nix.nix
+  nix ? nixVersions.stable,
   libpath ? ../..,
   # Random seed
   seed ? null,
@@ -15,7 +17,7 @@
 pkgs.runCommand "lib-path-tests"
   {
     nativeBuildInputs = [
-      nixVersions.stable
+      nix
     ]
     ++ (with pkgs; [
       jq
diff --git a/lib/tests/test-with-nix.nix b/lib/tests/test-with-nix.nix
index 24060f70f8f2..525123c951ac 100644
--- a/lib/tests/test-with-nix.nix
+++ b/lib/tests/test-with-nix.nix
@@ -19,7 +19,8 @@ pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}"
   {
     buildInputs = [
       (import ../path/tests {
-        inherit pkgs;
+        inherit pkgs nix;
+        nixVersions = abort "should not be used";
       })
     ];
     nativeBuildInputs = [
