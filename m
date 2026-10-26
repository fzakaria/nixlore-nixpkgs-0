From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaction: 2.6.0 -> 2.7.0
Date: Mon, 26 Oct 2026 10:46:00 +0000
Message-ID: <579172.patch.782f9b4fae63@nixpkgs.nixlore.dev>
In-Reply-To: <579172@nixpkgs.nixlore.dev>
References: <579172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579172/commits/782f9b4fae6334952b7350f993650314adfd4f88
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaking release

Changelog: https://framagit.org/ppom/reaction/-/releases/v2.7.0
Diff: https://framagit.org/ppom/reaction/-/compare/v2.6.0...v2.7.0

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/re/reaction/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
index cd07c205f522..ed1b61058f2d 100644
--- a/pkgs/by-name/re/reaction/package.nix
+++ b/pkgs/by-name/re/reaction/package.nix
@@ -13,17 +13,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "reaction";
-  version = "2.6.0";
+  version = "2.7.0";
 
   src = fetchFromGitLab {
     domain = "framagit.org";
     owner = "ppom";
     repo = "reaction";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8AAebeVbonWipmdwwdHp5W+uDBa9ueMZ50eYWfqGKV0=";
+    hash = "sha256-W03ehUuzVFBWmUz5HqWwLjSFV8yMU25ZWP5zdCu9hDo=";
   };
 
-  cargoHash = "sha256-SOMYAdaMY3GGJotZRRY62rV9L0p86OJodC291oc76YQ=";
+  cargoHash = "sha256-xMeypqecqYSugmFxSuaC+ZI55XD90ouwG4IYFhS4RpQ=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -42,6 +42,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=ip_pattern_matches"
     # flaky and fails in hydra
     "--skip=concepts::config::tests::merge_config_distinct_concurrency"
+    # Action environment reset clears PATH, causing bare `env` command lookup to fail in sandbox
+    "--skip=concepts::action::tests::action_env"
   ];
 
   cargoTestFlags = [
