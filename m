From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-node: 1.4.0 -> 1.5.0
Date: Tue, 30 Sep 2025 13:06:46 +0000
Message-ID: <447476.patch.a10354e6ce42@nixpkgs.nixlore.dev>
In-Reply-To: <447476@nixpkgs.nixlore.dev>
References: <447476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447476/commits/a10354e6ce422f7506de8600272b3513ba544cde
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8b399523a79f8710fa070a451ec3aaf90af00422)
---
 nixos/tests/radicle.nix                  | 2 +-
 pkgs/by-name/ra/radicle-node/package.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/radicle.nix b/nixos/tests/radicle.nix
index 397a3b5a7b8f..0c7c93359dae 100644
--- a/nixos/tests/radicle.nix
+++ b/nixos/tests/radicle.nix
@@ -203,7 +203,7 @@ in
       with subtest("alice can receive the patch"):
         alice.wait_until_succeeds("test 1 = \"$(rad stats | jq .local.patches)\"")
         alice.succeed(
-          f"cd /tmp/repo && rad patch show {bob_repo_patch1_pid} | grep 'opened by bob'",
+          f"cd /tmp/repo && rad patch show {bob_repo_patch1_pid} | grep -E '{bob_repo_patch1_pid[:7]} @ .+ by bob'",
           f"cd /tmp/repo && rad patch checkout {bob_repo_patch1_pid}"
         )
         assert alice.succeed("cat /tmp/repo/testfile") == "hello alice\n"
diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
index 753c25a78af8..f7bd37f5f5b9 100644
--- a/pkgs/by-name/ra/radicle-node/package.nix
+++ b/pkgs/by-name/ra/radicle-node/package.nix
@@ -21,13 +21,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-node";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromRadicle {
     seed = "seed.radicle.xyz";
     repo = "z3gqcJUoA1n9HaHKufZs5FCSGazv5";
     tag = "releases/${finalAttrs.version}";
-    hash = "sha256-e5Zelu3g8m9u5NtyABkIV4wOed9cq58xSaxginoDb2Q=";
+    hash = "sha256-/dWeG2jKCnfg7fwPP+BbRmEvM7rCppGYh2aeftcg3SY=";
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse HEAD > $out/.git_head
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  cargoHash = "sha256-64SDz0wHKcp/tPGDDOlCRFr3Z1q6cWOafhP0howSFhA=";
+  cargoHash = "sha256-4URBtN5lyzFPaLJUf/HPAL2ugRUa6sZhpDeiFR0W7cc=";
 
   env.RADICLE_VERSION = finalAttrs.version;
 
