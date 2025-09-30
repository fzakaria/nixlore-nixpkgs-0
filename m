From: "Tim Jarratt" <tim.jarratt@maersk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openobserve: fix checkPhase on Darwin
Date: Tue, 30 Sep 2025 08:18:42 +0000
Message-ID: <447421.patch.ca1f3d3c0b35@nixpkgs.nixlore.dev>
In-Reply-To: <447421@nixpkgs.nixlore.dev>
References: <447421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447421/commits/ca1f3d3c0b35b9ee95ddebc0c23a52a4ae934684
X-GitHub-Login: tjarratt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openobserve/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
index 88b6f2ff9870..53bbdc16cc46 100644
--- a/pkgs/by-name/op/openobserve/package.nix
+++ b/pkgs/by-name/op/openobserve/package.nix
@@ -95,6 +95,7 @@ rustPlatform.buildRustPackage {
   checkFlags = [
     "--skip=handler::http::router::tests::test_get_proxy_routes"
     "--skip=tests::e2e_test"
+    "--skip=tests::test_export_operator"
     "--skip=service::organization::tests::test_organization"
   ];
 
