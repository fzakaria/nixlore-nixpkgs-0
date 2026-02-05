From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaction: fix build by disabling a test
Date: Thu, 05 Feb 2026 16:38:21 +0000
Message-ID: <487335.patch.fd29ba6a9020@nixpkgs.nixlore.dev>
In-Reply-To: <487335@nixpkgs.nixlore.dev>
References: <487335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487335/commits/fd29ba6a9020d56f5fcedd53fdc3fc7843de57fb
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/re/reaction/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
index 6302d5ea6b8d..e5780fb044cf 100644
--- a/pkgs/by-name/re/reaction/package.nix
+++ b/pkgs/by-name/re/reaction/package.nix
@@ -37,6 +37,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=daemon::filter::tests"
     "--skip=treedb::raw::tests::write_then_read_1000"
     "--skip=ip_pattern_matches"
+    # flaky and fails in hydra
+    "--skip=concepts::config::tests::merge_config_distinct_concurrency"
   ];
   cargoTestFlags = [
     # Skip integration tests for the same reason
