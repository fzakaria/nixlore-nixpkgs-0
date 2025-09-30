From: "Tim Jarratt" <tim.jarratt@maersk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] OpenObserve : Add breadcrumb comment
Date: Tue, 30 Sep 2025 08:18:43 +0000
Message-ID: <447421.patch.461b389ffd65@nixpkgs.nixlore.dev>
In-Reply-To: <447421@nixpkgs.nixlore.dev>
References: <447421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447421/commits/461b389ffd654d0d6e6f2d5fca5730ac37ea6959
X-GitHub-Login: tjarratt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openobserve/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
index 53bbdc16cc46..3b65726b5611 100644
--- a/pkgs/by-name/op/openobserve/package.nix
+++ b/pkgs/by-name/op/openobserve/package.nix
@@ -95,6 +95,8 @@ rustPlatform.buildRustPackage {
   checkFlags = [
     "--skip=handler::http::router::tests::test_get_proxy_routes"
     "--skip=tests::e2e_test"
+    # test_export_operator unit test panics when run on the 0.14.7 release
+    # see this issue for more details : https://github.com/NixOS/nixpkgs/issues/447106
     "--skip=tests::test_export_operator"
     "--skip=service::organization::tests::test_organization"
   ];
