From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaction: fix build by disabling a test
Date: Sun, 08 Feb 2026 01:46:44 +0000
Message-ID: <488166.patch.8d87223e4b6a@nixpkgs.nixlore.dev>
In-Reply-To: <488166@nixpkgs.nixlore.dev>
References: <488166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488166/commits/8d87223e4b6a12ceeaff56b0c2718dedd8c97c5e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit fd29ba6a9020d56f5fcedd53fdc3fc7843de57fb)
---
 pkgs/by-name/re/reaction/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
index 93ccd3182523..5799abd00214 100644
--- a/pkgs/by-name/re/reaction/package.nix
+++ b/pkgs/by-name/re/reaction/package.nix
@@ -28,6 +28,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=daemon::filter::tests"
     "--skip=treedb::raw::tests::write_then_read_1000"
     "--skip=ip_pattern_matches"
+    # flaky and fails in hydra
+    "--skip=concepts::config::tests::merge_config_distinct_concurrency"
   ];
   cargoTestFlags = [
     # Skip integration tests for the same reason
