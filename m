From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openobserve: skip tests requiring database setup
Date: Mon, 29 Sep 2025 23:31:05 +0000
Message-ID: <447344.patch.d1003447f791@nixpkgs.nixlore.dev>
In-Reply-To: <447344@nixpkgs.nixlore.dev>
References: <447344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447344/commits/d1003447f791d78ee982ece7900c79855b39283f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add checkFlags to skip test_create_view_post and test_write which
require database tables unavailable in the build sandbox.
---
 pkgs/by-name/op/openobserve/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
index 88b6f2ff9870..f85348d4eb45 100644
--- a/pkgs/by-name/op/openobserve/package.nix
+++ b/pkgs/by-name/op/openobserve/package.nix
@@ -96,6 +96,8 @@ rustPlatform.buildRustPackage {
     "--skip=handler::http::router::tests::test_get_proxy_routes"
     "--skip=tests::e2e_test"
     "--skip=service::organization::tests::test_organization"
+    "--skip=handler::http::request::search::saved_view::tests::test_create_view_post"
+    "--skip=service::metadata::trace_list_index::tests::test_write"
   ];
 
   passthru.updateScript = gitUpdater {
